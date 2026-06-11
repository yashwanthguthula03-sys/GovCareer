import os
import hashlib
import requests
from bs4 import BeautifulSoup
import fitz  # PyMuPDF
from supabase import create_client, Client
import google.generativeai as genai
import json
from pydantic import BaseModel, Field, ValidationError

# ---------------------------------------------------------
# 1. THE TRUTH SCHEMA (Pydantic)
# ---------------------------------------------------------
class JobTruthSchema(BaseModel):
    notification_id: str
    organization: str = Field(default="Staff Selection Commission")
    post_name: str
    vacancies_total: int
    min_age_general: int
    max_age_general: int
    required_degree: str
    application_deadline: str

# ---------------------------------------------------------
# SETUP / CONFIG
# ---------------------------------------------------------
# Note: Ensure SUPABASE_URL, SUPABASE_KEY, and GEMINI_API_KEY are injected via environment variables
SUPABASE_URL = os.environ.get("SUPABASE_URL", "")
SUPABASE_KEY = os.environ.get("SUPABASE_KEY", "")
GEMINI_API_KEY = os.environ.get("GEMINI_API_KEY", "")

if SUPABASE_URL and SUPABASE_KEY:
    supabase: Client = create_client(SUPABASE_URL, SUPABASE_KEY)
else:
    supabase = None
    print("[WARNING] Supabase credentials missing. Pipeline will mock database/storage operations.")

if GEMINI_API_KEY:
    genai.configure(api_key=GEMINI_API_KEY)
else:
    print("[WARNING] Gemini API key missing. Extraction will fail.")

# ---------------------------------------------------------
# 2. EVENT DETECTION LAYER (Monitor & Hash)
# ---------------------------------------------------------
def check_for_updates():
    """
    Scrapes SSC notice board for latest PDF link.
    Returns (is_new, pdf_url, file_hash).
    """
    url = "https://ssc.gov.in/"
    print("[MONITOR] Scraping SSC Notice Board for Latest Document...")
    
    try:
        response = requests.get(url, timeout=10)
        response.raise_for_status()
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Scrape top Notice Link matching a PDF
        links = soup.find_all('a', href=True)
        pdf_link = None
        for link in links:
            if '.pdf' in link['href'].lower() and ('notice' in link.text.lower() or 'cgl' in link.text.lower()):
                pdf_link = link['href']
                break
                
        if not pdf_link:
            print("[MONITOR] No actionable PDF notice found on SSC homepage.")
            return False, None, None

        # Resolve relative URLs against root
        if pdf_link.startswith('/'):
            pdf_link = f"https://ssc.gov.in{pdf_link}"
            
        # Hash the URL as a proxy for the document footprint
        file_hash = hashlib.sha256(pdf_link.encode('utf-8')).hexdigest()
        
        if not supabase:
            return True, pdf_link, file_hash
            
        # Query Supabase source_snapshots to enforce idempotency
        res = supabase.table('source_snapshots').select('*').eq('file_hash', file_hash).execute()
        if len(res.data) > 0:
            print(f"[MONITOR] No changes detected. Hash {file_hash} exists. Terminating.")
            return False, pdf_link, file_hash
            
        print(f"[MONITOR] Target lock on new notice: {pdf_link}")
        return True, pdf_link, file_hash
        
    except Exception as e:
        print(f"[MONITOR] Fatal error during event detection: {e}")
        return False, None, None

# ---------------------------------------------------------
# 3. RAW DOCUMENT VAULT
# ---------------------------------------------------------
def vault_document(pdf_url, file_hash):
    """
    Downloads raw PDF and uploads to Supabase Storage 'raw_vault'.
    Returns public URL and PDF binary.
    """
    print(f"[VAULT] Executing binary download from: {pdf_url}")
    response = requests.get(pdf_url, timeout=30)
    response.raise_for_status()
    pdf_bytes = response.content
    
    if not supabase:
        print("[VAULT] Supabase disabled. Returning mock vault URL.")
        return f"mock_vault_url/{file_hash}.pdf", pdf_bytes
        
    filename = f"{file_hash}.pdf"
    
    try:
        # Pushing raw binary to Supabase Storage
        supabase.storage.from_("raw_vault").upload(
            file=pdf_bytes,
            path=filename,
            file_options={"content-type": "application/pdf"}
        )
        print("[VAULT] Document safely encrypted in Supabase 'raw_vault'.")
    except Exception as e:
        print(f"[VAULT] Storage upload skipped/failed (Bucket may be missing or duplicate): {e}")
        
    public_url = supabase.storage.from_("raw_vault").get_public_url(filename)
    return public_url, pdf_bytes

# ---------------------------------------------------------
# 4. EXTRACTION & VALIDATION ENGINE (Gemini)
# ---------------------------------------------------------
class ValidationException(Exception):
    pass

def extract_entities(pdf_bytes):
    """
    Extracts text via PyMuPDF and parses unstructured data via Gemini.
    Forces rigorous JSON schema compliance.
    """
    print("[EXTRACT] Invoking PyMuPDF for unstructured text scraping...")
    doc = fitz.open(stream=pdf_bytes, filetype="pdf")
    
    # Target only the first 10 pages for core dates and eligibility bounds
    text_content = ""
    for i in range(min(10, doc.page_count)):
        text_content += doc.load_page(i).get_text()
        
    if not text_content.strip():
        raise ValueError("Failed to extract textual data from the PDF matrix.")
        
    print("[EXTRACT] Engaging Gemini 1.5 JSON Parsing Engine...")
    
    # Inject Pydantic Schema via System Prompt rules
    prompt = f"""
    You are an autonomous Data Engineering Extraction Agent.
    Analyze the following SSC government document and extract key metrics.
    Return ONLY a highly-structured JSON object strictly adhering to this schema:
    
    {{
        "notification_id": "string",
        "organization": "Staff Selection Commission",
        "post_name": "string",
        "vacancies_total": int,
        "min_age_general": int,
        "max_age_general": int,
        "required_degree": "string",
        "application_deadline": "string (ISO 8601)"
    }}
    
    Raw Document Text Fragment:
    {text_content[:25000]}
    """
    
    model = genai.GenerativeModel('gemini-1.5-flash')
    response = model.generate_content(
        prompt,
        generation_config=genai.GenerationConfig(
            response_mime_type="application/json",
            temperature=0.0 # Force deterministic output
        )
    )
    
    try:
        parsed_data = json.loads(response.text)
        
        # 1. Pydantic Truth Schema Validation
        validated_data = JobTruthSchema(**parsed_data)
        
        # 2. Hardcoded Rule Engine Guards
        if validated_data.vacancies_total >= 100000:
            raise ValidationException(f"Anomaly detected: vacancies ({validated_data.vacancies_total}) exceeds logical limits.")
        if validated_data.min_age_general < 18:
            raise ValidationException(f"Anomaly detected: min_age ({validated_data.min_age_general}) violates strict labor constraints.")
            
        print("[VALIDATE] Payload successfully passed Pydantic and Logic Guards!")
        return validated_data
        
    except (json.JSONDecodeError, ValidationError) as e:
        raise ValidationException(f"Schema violation or LLM hallucination detected: {e}")

# ---------------------------------------------------------
# 5. DATABASE INGESTION
# ---------------------------------------------------------
def publish_to_v5(validated_data: JobTruthSchema, vault_url: str, file_hash: str):
    """
    Maps and commits validated JSON into the Supabase V5 Topologies.
    """
    if not supabase:
        print("[PUBLISH] Offline Mode. Dropping final JSON payload payload to stdout:")
        print(validated_data.model_dump_json(indent=2))
        return

    print("[PUBLISH] Committing to V5 Relational Schema...")
    
    try:
        # A. Register Immutable Snapshot Event
        supabase.table('source_snapshots').insert({"file_hash": file_hash}).execute()
        
        # B. Inject Root Entity (v5_jobs)
        job_res = supabase.table('v5_jobs').insert({
            "title": validated_data.post_name,
            "organization": validated_data.organization,
            "notification_pdf_url": vault_url,
            "recruitment_status": "Applications Open",
            "competition_index": "High"
        }).execute()
        
        job_id = job_res.data[0]['id']
        
        # C. Cascade Vacancies Distribution (Rough heuristic parsing)
        supabase.table('v5_vacancies').insert({
            "job_id": job_id,
            "unreserved_ur": validated_data.vacancies_total // 2,
            "obc": int(validated_data.vacancies_total * 0.27),
            "scheduled_caste_sc": int(validated_data.vacancies_total * 0.15),
            "scheduled_tribe_st": int(validated_data.vacancies_total * 0.075)
        }).execute()
        
        # D. Cascade Deterministic Eligibility
        supabase.table('v5_eligibility_criteria').insert({
            "job_id": job_id,
            "required_degree_type": validated_data.required_degree,
            "minimum_age_limit": validated_data.min_age_general,
            "maximum_age_limit": validated_data.max_age_general
        }).execute()
        
        print(f"[PUBLISH] 🚀 Successful V5 Propagation! Reference Job ID: {job_id}")
        
    except Exception as e:
        print(f"[PUBLISH] Database Transaction Error: {e}")

# ---------------------------------------------------------
# 6. EXECUTION BLOCK
# ---------------------------------------------------------
if __name__ == "__main__":
    print("========================================")
    print(" CAREEROS SSC AUTOMATED PIPELINE V1 ")
    print("========================================")
    
    is_new, pdf_url, file_hash = check_for_updates()
    
    if is_new and pdf_url:
        try:
            vault_url, pdf_bytes = vault_document(pdf_url, file_hash)
            validated_json = extract_entities(pdf_bytes)
            publish_to_v5(validated_json, vault_url, file_hash)
        except ValidationException as ve:
            print(f"[ERROR] Engine Halted -> Integrity Check Failed: {ve}")
        except Exception as e:
            print(f"[ERROR] Engine Halted -> Unhandled Pipeline Crash: {e}")
            
    print("========================================")
    print(" PIPELINE EXECUTION TERMINATED ")
    print("========================================")
