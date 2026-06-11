-- =================================================================================
-- CAREER INTELLIGENCE SYSTEM (CIS) SCHEMA
-- =================================================================================
-- This schema establishes the global knowledge graph for the CIS, defining
-- careers, skills, their relationships, and linking them to user profiles.
-- Execute this in your Supabase SQL Editor.
-- =================================================================================

-- 1. cis_careers (The Career Object)
CREATE TABLE public.cis_careers (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    career_name TEXT NOT NULL,
    category TEXT NOT NULL, -- e.g., Gov, Tech, Finance, etc.
    difficulty_score INTEGER CHECK (difficulty_score >= 0 AND difficulty_score <= 100) DEFAULT 0,
    competition_score INTEGER CHECK (competition_score >= 0 AND competition_score <= 100) DEFAULT 0,
    demand_score INTEGER CHECK (demand_score >= 0 AND demand_score <= 100) DEFAULT 0,
    stability_score INTEGER CHECK (stability_score >= 0 AND stability_score <= 100) DEFAULT 0,
    ai_impact_score INTEGER CHECK (ai_impact_score >= 0 AND ai_impact_score <= 100) DEFAULT 0,
    ground_reality TEXT,
    misconceptions TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS (Read-only for users, managed by admins)
ALTER TABLE public.cis_careers ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Careers are viewable by everyone" ON public.cis_careers FOR SELECT USING (true);


-- 2. cis_skills (The Global Skills Graph)
CREATE TABLE public.cis_skills (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    skill_name TEXT NOT NULL UNIQUE,
    category TEXT NOT NULL,
    market_value INTEGER CHECK (market_value >= 0 AND market_value <= 100) DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE public.cis_skills ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Skills are viewable by everyone" ON public.cis_skills FOR SELECT USING (true);


-- 3. cis_career_skills (The Mapping Table)
CREATE TABLE public.cis_career_skills (
    career_id UUID REFERENCES public.cis_careers(id) ON DELETE CASCADE,
    skill_id UUID REFERENCES public.cis_skills(id) ON DELETE CASCADE,
    importance_weight INTEGER CHECK (importance_weight >= 1 AND importance_weight <= 10) DEFAULT 5,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    PRIMARY KEY (career_id, skill_id)
);

-- Enable RLS
ALTER TABLE public.cis_career_skills ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Career skill mappings are viewable by everyone" ON public.cis_career_skills FOR SELECT USING (true);


-- 4. Create career_twin (if it doesn't exist)
-- Since the database is fresh, we will create the core twin table 
-- and include the target_career_id foreign key directly.
CREATE TABLE IF NOT EXISTS public.career_twin (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL UNIQUE, -- Link to auth.users if needed
    "current_role" TEXT,
    target_role TEXT,
    target_country TEXT,
    career_score INTEGER DEFAULT 0,
    target_career_id UUID REFERENCES public.cis_careers(id) ON DELETE SET NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE public.career_twin ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can read own twin" ON public.career_twin FOR SELECT USING (true); -- Adjust RLS later based on auth.uid()

-- Optional: Create an index for faster lookups when querying a user's target career
CREATE INDEX idx_career_twin_target_career ON public.career_twin(target_career_id);
