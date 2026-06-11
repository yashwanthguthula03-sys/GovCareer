-- 02_trust_framework.sql
-- V5 TRUST FRAMEWORK & DATA CONFIDENCE ENGINE

-- Define ENUM for verification status
DO $$ BEGIN
    CREATE TYPE verification_status_enum AS ENUM ('unverified', 'verified_auto', 'verified_manual');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- Append verification columns to opportunities table
ALTER TABLE opportunities 
ADD COLUMN IF NOT EXISTS verification_status verification_status_enum DEFAULT 'unverified',
ADD COLUMN IF NOT EXISTS source_reliability_score FLOAT,
ADD COLUMN IF NOT EXISTS last_verified_at TIMESTAMPTZ,
ADD COLUMN IF NOT EXISTS official_notification_hash VARCHAR;
