-- 01_init_v4_schema.sql
-- V4 GOVERNMENT OPPORTUNITY GRAPH

-- Enable UUID extension if not already enabled
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 1. CORE OPPORTUNITY TABLE
DO $$ BEGIN
    CREATE TYPE opportunity_status AS ENUM ('active', 'upcoming', 'closed', 'result_out');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

CREATE TABLE IF NOT EXISTS opportunities (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    organization VARCHAR NOT NULL,
    post_name VARCHAR NOT NULL,
    status opportunity_status NOT NULL,
    total_vacancies INT,
    base_salary_min INT,
    base_salary_max INT,
    application_deadline TIMESTAMPTZ,
    official_notification_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. ELIGIBILITY RULES ENGINE (The Moat)
CREATE TABLE IF NOT EXISTS eligibility_rules (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    opportunity_id UUID NOT NULL REFERENCES opportunities(id) ON DELETE CASCADE,
    min_age_general INT,
    max_age_general INT,
    required_education_level VARCHAR,
    required_experience_years INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. RECRUITMENT HISTORY (Trend Analysis)
CREATE TABLE IF NOT EXISTS historical_trends (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    exam_family VARCHAR NOT NULL,
    year INT NOT NULL,
    historical_vacancies INT,
    general_cutoff_score FLOAT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Add read-optimized indexes
CREATE INDEX IF NOT EXISTS idx_opportunities_status ON opportunities(status);
CREATE INDEX IF NOT EXISTS idx_opportunities_deadline ON opportunities(application_deadline);
CREATE INDEX IF NOT EXISTS idx_eligibility_opportunity_id ON eligibility_rules(opportunity_id);
CREATE INDEX IF NOT EXISTS idx_historical_exam_family ON historical_trends(exam_family);
