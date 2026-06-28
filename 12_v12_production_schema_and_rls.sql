-- 0. Drop existing tables for clean schema application
DROP TABLE IF EXISTS rule_configs, notifications, core_profiles, saved_jobs, user_reports CASCADE;

-- 1. Create Rule Configs
CREATE TABLE rule_configs (
    rule_set_id TEXT PRIMARY KEY, -- e.g., 'SSC_STANDARD', 'UPSC_STANDARD'
    sc_relaxation INT DEFAULT 5,
    st_relaxation INT DEFAULT 5,
    obc_relaxation INT DEFAULT 3,
    ews_relaxation INT DEFAULT 0,
    pwd_relaxation INT DEFAULT 10,
    qualification_hierarchy JSONB DEFAULT '{}'::jsonb
);

-- 2. Create Notifications Table
CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    organization TEXT NOT NULL,
    department TEXT,
    state TEXT DEFAULT 'Central',
    status TEXT DEFAULT 'DRAFT' CHECK (status IN ('DRAFT', 'PUBLISHED', 'ARCHIVED')),
    vacancies INT,
    min_age INT,
    max_age INT,
    qualification TEXT[], -- Array to hold multiple eligible degrees (e.g., ['B.Tech', 'Degree'])
    salary_min NUMERIC,
    salary_max NUMERIC,
    application_start DATE,
    application_end DATE,
    last_date DATE NOT NULL,
    official_url TEXT,
    pdf_url TEXT,
    notification_number TEXT,
    age_rule_set TEXT REFERENCES rule_configs(rule_set_id),
    content_hash TEXT, -- Great for deduplication from your n8n pipeline
    verification_score INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Create Core Profiles
CREATE TABLE core_profiles (
    user_id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    birth_year INT,
    category TEXT CHECK (category IN ('UR', 'OBC', 'SC', 'ST', 'EWS', 'PWD')),
    highest_qualification TEXT, -- e.g., 'BTECH_CSE'
    qualifications TEXT[],      -- e.g., ['10TH', '12TH', 'BTECH_CSE']
    state TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. Create Saved Jobs
CREATE TABLE saved_jobs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    notification_id UUID REFERENCES notifications(id) ON DELETE CASCADE,
    saved_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(user_id, notification_id) -- Prevents saving the same job twice
);

-- 5. Create User Reports
CREATE TABLE user_reports (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    job_id UUID REFERENCES notifications(id) ON DELETE CASCADE,
    report_type TEXT CHECK (report_type IN ('wrong_age', 'dead_link', 'wrong_date', 'wrong_state', 'other')),
    status TEXT DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'REVIEWED', 'RESOLVED')),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS on all tables
ALTER TABLE rule_configs ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE core_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE saved_jobs ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_reports ENABLE ROW LEVEL SECURITY;

-- Notifications: Public can read PUBLISHED only
CREATE POLICY "Public can view published notifications" 
ON notifications FOR SELECT TO anon, authenticated USING (status = 'PUBLISHED');

-- Profiles: Users can only read and update their own profile
CREATE POLICY "Users manage their own profile" 
ON core_profiles FOR ALL USING (auth.uid() = user_id);

-- Saved Jobs: Users can only see and manage their own saves
CREATE POLICY "Users manage their own saves" 
ON saved_jobs FOR ALL USING (auth.uid() = user_id);

-- Reports: Users can insert and view their own reports
CREATE POLICY "Users manage their own reports" 
ON user_reports FOR ALL USING (auth.uid() = user_id);

-- Rule Configs: Read only for everyone (Admin handles inserts)
CREATE POLICY "Public can view rule configs" 
ON rule_configs FOR SELECT USING (true);

-- 6. Triggers and Functions
-- Function to expand highest_qualification into qualifications array
CREATE OR REPLACE FUNCTION expand_user_qualifications()
RETURNS TRIGGER AS $$
DECLARE
    expanded_quals JSONB;
BEGIN
    -- Fetch the hierarchy mapping from the active rule config.
    -- We assume the first rule config holds the global mapping.
    SELECT qualification_hierarchy -> NEW.highest_qualification 
    INTO expanded_quals
    FROM rule_configs 
    LIMIT 1;

    IF expanded_quals IS NOT NULL THEN
        -- Convert JSONB array to Postgres TEXT[] array
        NEW.qualifications := ARRAY(SELECT jsonb_array_elements_text(expanded_quals));
    ELSE
        -- Fallback: just store the highest_qualification if no mapping is found
        NEW.qualifications := ARRAY[NEW.highest_qualification];
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger to run before insert or update on core_profiles
CREATE TRIGGER update_qualifications_array
BEFORE INSERT OR UPDATE OF highest_qualification ON core_profiles
FOR EACH ROW
EXECUTE FUNCTION expand_user_qualifications();

-- 7. Validation Firewall
ALTER TABLE notifications 
ADD CONSTRAINT enforce_published_completeness 
CHECK (
  status != 'PUBLISHED' OR (
    min_age IS NOT NULL AND 
    max_age IS NOT NULL AND 
    vacancies IS NOT NULL AND 
    last_date IS NOT NULL AND 
    official_url IS NOT NULL
  )
);
