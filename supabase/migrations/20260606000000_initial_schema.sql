-- Supabase Database Schema Migration
-- Features: Core Identity, Career Twin, Fitness, progression, AI, System
-- RLS and UUID extensions included.

-- Ensure UUID extension is available
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ─────────────────────────────────────────────────────────────────────────────
-- AUTOMATIC TIMESTAMP TRIGGER
-- ─────────────────────────────────────────────────────────────────────────────
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- ─────────────────────────────────────────────────────────────────────────────
-- 1. CORE IDENTITY
-- ─────────────────────────────────────────────────────────────────────────────

CREATE TABLE profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    email TEXT UNIQUE NOT NULL,
    full_name TEXT,
    avatar_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────────────────────
-- 2. CAREER TWIN & CAPABILITIES
-- ─────────────────────────────────────────────────────────────────────────────

CREATE TABLE career_twin (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    current_role TEXT,
    target_role TEXT,
    target_country TEXT,
    career_score INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE skills (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    proficiency_level TEXT,
    is_target_skill BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE projects (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    description TEXT,
    url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE certificates (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    issuer TEXT,
    date_acquired DATE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────────────────────
-- 3. CAREER FITNESS & ANALYTICS
-- ─────────────────────────────────────────────────────────────────────────────

CREATE TABLE career_fitness (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    total_score INTEGER DEFAULT 0,
    last_calculated_at TIMESTAMPTZ DEFAULT NOW(),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE career_momentum (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    weekly_delta INTEGER DEFAULT 0,
    streak_days INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE readiness_scores (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    track_type TEXT NOT NULL, -- e.g. 'SOFTWARE', 'GOVERNMENT'
    score INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE forecasts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    projected_score INTEGER DEFAULT 0,
    timeframe_days INTEGER,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────────────────────
-- 4. PROGRESSION & GAMIFICATION
-- ─────────────────────────────────────────────────────────────────────────────

CREATE TABLE missions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    title TEXT NOT NULL,
    description TEXT,
    points_reward INTEGER DEFAULT 0,
    track_type TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE user_missions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    mission_id UUID NOT NULL REFERENCES missions(id) ON DELETE CASCADE,
    status TEXT DEFAULT 'PENDING',
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE evidence (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    user_mission_id UUID NOT NULL REFERENCES user_missions(id) ON DELETE CASCADE,
    proof_url TEXT,
    verification_status TEXT DEFAULT 'PENDING',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────────────────────
-- 5. AI INTEGRATIONS
-- ─────────────────────────────────────────────────────────────────────────────

CREATE TABLE ai_memory (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    key TEXT NOT NULL,
    value JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE ai_conversations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    role TEXT NOT NULL, -- 'user', 'assistant'
    message TEXT NOT NULL,
    tokens_used INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────────────────────
-- 6. SYSTEM
-- ─────────────────────────────────────────────────────────────────────────────

CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    body TEXT,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE analytics_events (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    event_name TEXT NOT NULL,
    metadata JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW()
    -- No updated_at for append-only logs
);

-- ─────────────────────────────────────────────────────────────────────────────
-- APPLY UPDATE TRIGGERS
-- ─────────────────────────────────────────────────────────────────────────────
CREATE TRIGGER update_profiles_modtime BEFORE UPDATE ON profiles FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_career_twin_modtime BEFORE UPDATE ON career_twin FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_skills_modtime BEFORE UPDATE ON skills FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_projects_modtime BEFORE UPDATE ON projects FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_certificates_modtime BEFORE UPDATE ON certificates FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_career_fitness_modtime BEFORE UPDATE ON career_fitness FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_career_momentum_modtime BEFORE UPDATE ON career_momentum FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_readiness_scores_modtime BEFORE UPDATE ON readiness_scores FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_forecasts_modtime BEFORE UPDATE ON forecasts FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_missions_modtime BEFORE UPDATE ON missions FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_user_missions_modtime BEFORE UPDATE ON user_missions FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_evidence_modtime BEFORE UPDATE ON evidence FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_ai_memory_modtime BEFORE UPDATE ON ai_memory FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_ai_conversations_modtime BEFORE UPDATE ON ai_conversations FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_notifications_modtime BEFORE UPDATE ON notifications FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();

-- ─────────────────────────────────────────────────────────────────────────────
-- INDEXES
-- ─────────────────────────────────────────────────────────────────────────────
CREATE INDEX idx_career_twin_user ON career_twin(user_id);
CREATE INDEX idx_skills_user ON skills(user_id);
CREATE INDEX idx_projects_user ON projects(user_id);
CREATE INDEX idx_certificates_user ON certificates(user_id);
CREATE INDEX idx_fitness_user ON career_fitness(user_id);
CREATE INDEX idx_momentum_user ON career_momentum(user_id);
CREATE INDEX idx_readiness_user ON readiness_scores(user_id);
CREATE INDEX idx_forecasts_user ON forecasts(user_id);
CREATE INDEX idx_user_missions_user ON user_missions(user_id);
CREATE INDEX idx_evidence_user ON evidence(user_id);
CREATE INDEX idx_ai_memory_user ON ai_memory(user_id);
CREATE INDEX idx_ai_conv_user ON ai_conversations(user_id);
CREATE INDEX idx_notif_user ON notifications(user_id);
CREATE INDEX idx_analytics_user ON analytics_events(user_id);

-- ─────────────────────────────────────────────────────────────────────────────
-- ROW LEVEL SECURITY (RLS)
-- ─────────────────────────────────────────────────────────────────────────────

-- Enable RLS everywhere
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE career_twin ENABLE ROW LEVEL SECURITY;
ALTER TABLE skills ENABLE ROW LEVEL SECURITY;
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE certificates ENABLE ROW LEVEL SECURITY;
ALTER TABLE career_fitness ENABLE ROW LEVEL SECURITY;
ALTER TABLE career_momentum ENABLE ROW LEVEL SECURITY;
ALTER TABLE readiness_scores ENABLE ROW LEVEL SECURITY;
ALTER TABLE forecasts ENABLE ROW LEVEL SECURITY;
ALTER TABLE missions ENABLE ROW LEVEL SECURITY; -- Global table
ALTER TABLE user_missions ENABLE ROW LEVEL SECURITY;
ALTER TABLE evidence ENABLE ROW LEVEL SECURITY;
ALTER TABLE ai_memory ENABLE ROW LEVEL SECURITY;
ALTER TABLE ai_conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE analytics_events ENABLE ROW LEVEL SECURITY;

-- Profiles: Users can view and update their own profile
CREATE POLICY "Users can view own profile" ON profiles FOR SELECT USING (auth.uid() = id);
CREATE POLICY "Users can insert own profile" ON profiles FOR INSERT WITH CHECK (auth.uid() = id);
CREATE POLICY "Users can update own profile" ON profiles FOR UPDATE USING (auth.uid() = id);

-- Global Policy Template for user_id tables
-- Generates SELECT, INSERT, UPDATE, DELETE matching auth.uid()
CREATE OR REPLACE FUNCTION create_standard_rls_policy(table_name text) RETURNS void AS $$
BEGIN
    EXECUTE format('CREATE POLICY "View own data" ON %I FOR SELECT USING (auth.uid() = user_id);', table_name);
    EXECUTE format('CREATE POLICY "Insert own data" ON %I FOR INSERT WITH CHECK (auth.uid() = user_id);', table_name);
    EXECUTE format('CREATE POLICY "Update own data" ON %I FOR UPDATE USING (auth.uid() = user_id);', table_name);
    EXECUTE format('CREATE POLICY "Delete own data" ON %I FOR DELETE USING (auth.uid() = user_id);', table_name);
END;
$$ LANGUAGE plpgsql;

-- Apply standard user_id policies
SELECT create_standard_rls_policy('career_twin');
SELECT create_standard_rls_policy('skills');
SELECT create_standard_rls_policy('projects');
SELECT create_standard_rls_policy('certificates');
SELECT create_standard_rls_policy('career_fitness');
SELECT create_standard_rls_policy('career_momentum');
SELECT create_standard_rls_policy('readiness_scores');
SELECT create_standard_rls_policy('forecasts');
SELECT create_standard_rls_policy('user_missions');
SELECT create_standard_rls_policy('evidence');
SELECT create_standard_rls_policy('ai_memory');
SELECT create_standard_rls_policy('ai_conversations');
SELECT create_standard_rls_policy('notifications');
SELECT create_standard_rls_policy('analytics_events');

-- Missions (Global/Read-only for all authenticated users)
CREATE POLICY "Anyone can view missions" ON missions FOR SELECT USING (auth.role() = 'authenticated');
-- Only admins/service role can insert/update missions.
