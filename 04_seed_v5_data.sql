-- V5 SEED DATA SCRIPT
-- Populates the V5 Relational Graph with highly realistic production-grade data

BEGIN;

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
SELECT 'V5 Data Indexed' as status;

COMMIT;
