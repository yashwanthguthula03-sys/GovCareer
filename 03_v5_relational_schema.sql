-- V5 RELATIONAL OPPORTUNITY GRAPH
-- Provision a highly optimized, strictly normalized schema to fuel the comprehensive structural requirements of V5.

-- Ensure clean execution via database transaction block
BEGIN;

-- 1. JOBS MASTER SCHEMA
CREATE TABLE IF NOT EXISTS v5_jobs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title VARCHAR(255) NOT NULL,
    organization VARCHAR(100) NOT NULL,
    notification_pdf_url TEXT,
    official_portal_url TEXT,
    recruitment_status VARCHAR(50) NOT NULL DEFAULT 'Applications Open',
    competition_index VARCHAR(30) NOT NULL DEFAULT 'Moderate',
    published_date TIMESTAMPTZ DEFAULT NOW(),
    updated_date TIMESTAMPTZ DEFAULT NOW()
);

-- 2. DETERMINISTIC ELIGIBILITY MATRIX
CREATE TABLE IF NOT EXISTS v5_eligibility_criteria (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    job_id UUID REFERENCES v5_jobs(id) ON DELETE CASCADE,
    required_degree_type TEXT NOT NULL,
    maximum_age_limit INT NOT NULL,
    minimum_age_limit INT NOT NULL DEFAULT 18,
    nationality_restriction VARCHAR(100) DEFAULT 'Indian Citizen',
    experience_years_required INT DEFAULT 0,
    category_relaxation_json JSONB
);

-- 3. CATEGORY VACANCY TOPOLOGY
CREATE TABLE IF NOT EXISTS v5_vacancies (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    job_id UUID REFERENCES v5_jobs(id) ON DELETE CASCADE,
    unreserved_ur INT DEFAULT 0,
    obc INT DEFAULT 0,
    scheduled_caste_sc INT DEFAULT 0,
    scheduled_tribe_st INT DEFAULT 0,
    ews INT DEFAULT 0,
    total_aggregate INT GENERATED ALWAYS AS (unreserved_ur + obc + scheduled_caste_sc + scheduled_tribe_st + ews) STORED
);

-- 4. MULTI-TIER SYLLABUS TAXONOMY
CREATE TABLE IF NOT EXISTS v5_syllabus_structures (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    job_id UUID REFERENCES v5_jobs(id) ON DELETE CASCADE,
    tier_level VARCHAR(50) NOT NULL, -- e.g., 'Tier-1', 'Mains'
    subject_domain VARCHAR(150) NOT NULL,
    topics_array TEXT[] NOT NULL
);

-- 5. HISTORICAL CUTOFF LOGISTICS
CREATE TABLE IF NOT EXISTS v5_historical_cutoffs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    job_id UUID REFERENCES v5_jobs(id) ON DELETE CASCADE,
    examination_year INT NOT NULL,
    ur_cutoff NUMERIC(6,2),
    obc_cutoff NUMERIC(6,2),
    sc_cutoff NUMERIC(6,2),
    st_cutoff NUMERIC(6,2)
);

-- 6. HIGH-SPEED PERFORMANCE INDEXING
CREATE INDEX IF NOT EXISTS idx_v5_jobs_status ON v5_jobs(recruitment_status);
CREATE INDEX IF NOT EXISTS idx_v5_eligibility_fk ON v5_eligibility_criteria(job_id);
CREATE INDEX IF NOT EXISTS idx_v5_vacancies_fk ON v5_vacancies(job_id);
CREATE INDEX IF NOT EXISTS idx_v5_syllabus_fk ON v5_syllabus_structures(job_id);

COMMIT;
