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
    tier_level VARCHAR(50) NOT NULL,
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

-- 7. V5 SEED DATA SCRIPT
WITH ssc_job AS (
    INSERT INTO v5_jobs (id, title, organization, recruitment_status, competition_index)
    VALUES (gen_random_uuid(), 'Combined Graduate Level (CGL) 2026', 'Staff Selection Commission', 'Applications Open', 'Very High')
    RETURNING id
),
ssc_eligibility AS (
    INSERT INTO v5_eligibility_criteria (job_id, required_degree_type, minimum_age_limit, maximum_age_limit, nationality_restriction)
    SELECT id, 'Any Bachelor''s Degree', 18, 32, 'Indian Citizen' FROM ssc_job
),
ssc_vacancies AS (
    INSERT INTO v5_vacancies (job_id, unreserved_ur, obc, scheduled_caste_sc, scheduled_tribe_st, ews)
    SELECT id, 3500, 2100, 1200, 600, 1000 FROM ssc_job
),
ssc_syllabus AS (
    INSERT INTO v5_syllabus_structures (job_id, tier_level, subject_domain, topics_array)
    SELECT id, 'Tier-1', 'Quantitative Aptitude', ARRAY['Number System', 'Percentages', 'Ratio', 'Algebra', 'Geometry'] FROM ssc_job
),
ssc_cutoffs AS (
    INSERT INTO v5_historical_cutoffs (job_id, examination_year, ur_cutoff, obc_cutoff, sc_cutoff, st_cutoff)
    SELECT id, 2025, 145.5, 138.0, 122.5, 115.0 FROM ssc_job
),

-- RECORD 2: ISRO SCIENTIST/ENGINEER 'SC'
isro_job AS (
    INSERT INTO v5_jobs (id, title, organization, recruitment_status, competition_index)
    VALUES (gen_random_uuid(), 'Scientist/Engineer ''SC''', 'Indian Space Research Organisation', 'Admit Card Released', 'High')
    RETURNING id
),
isro_eligibility AS (
    INSERT INTO v5_eligibility_criteria (job_id, required_degree_type, minimum_age_limit, maximum_age_limit, experience_years_required)
    SELECT id, 'B.E/B.Tech in CS/ECE/Mech with 65%', 18, 28, 0 FROM isro_job
),
isro_vacancies AS (
    INSERT INTO v5_vacancies (job_id, unreserved_ur, obc, scheduled_caste_sc, scheduled_tribe_st, ews)
    SELECT id, 150, 85, 50, 35, 0 FROM isro_job
),
isro_syllabus AS (
    INSERT INTO v5_syllabus_structures (job_id, tier_level, subject_domain, topics_array)
    SELECT id, 'Written Test', 'Computer Science', ARRAY['Data Structures', 'Algorithms', 'Operating Systems', 'Databases'] FROM isro_job
),
isro_cutoffs AS (
    INSERT INTO v5_historical_cutoffs (job_id, examination_year, ur_cutoff, obc_cutoff, sc_cutoff, st_cutoff)
    SELECT id, 2024, 125.0, 118.5, 105.0, 98.0 FROM isro_job
)
SELECT 'V5 Schema Created & Data Injected Successfully' as Output;

COMMIT;
