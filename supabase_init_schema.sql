-- =================================================================================
-- MODULE 1: DATABASE & AUTHENTICATION INFRASTRUCTURE
-- =================================================================================
-- This script initializes the core tables for the Career Fitness app and 
-- enforces Row Level Security (RLS) so users can only access their own data.
-- =================================================================================

-- 1. Create the `profiles` table
-- This table automatically links to Supabase's built-in auth.users table.
CREATE TABLE public.profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    display_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc', now()) NOT NULL
);

-- Enable RLS on profiles
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

-- Profiles RLS Policies
CREATE POLICY "Users can view their own profile" 
ON public.profiles FOR SELECT 
USING (auth.uid() = id);

CREATE POLICY "Users can insert their own profile" 
ON public.profiles FOR INSERT 
WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can update their own profile" 
ON public.profiles FOR UPDATE 
USING (auth.uid() = id)
WITH CHECK (auth.uid() = id);


-- 2. Create the `career_twins` table
-- This table stores the user's career vector and current status.
CREATE TABLE public.career_twins (
    user_id UUID PRIMARY KEY REFERENCES public.profiles(id) ON DELETE CASCADE,
    target_role TEXT,
    target_country TEXT,
    current_status TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc', now()) NOT NULL
);

-- Enable RLS on career_twins
ALTER TABLE public.career_twins ENABLE ROW LEVEL SECURITY;

-- Career Twins RLS Policies
CREATE POLICY "Users can view their own career twin" 
ON public.career_twins FOR SELECT 
USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own career twin" 
ON public.career_twins FOR INSERT 
WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own career twin" 
ON public.career_twins FOR UPDATE 
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);

-- =================================================================================
-- Optional but Recommended: Supabase Auth Trigger
-- Automatically creates a profile row when a new user signs up.
-- =================================================================================
CREATE OR REPLACE FUNCTION public.handle_new_user() 
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.profiles (id, display_name)
  VALUES (new.id, new.raw_user_meta_data->>'display_name');
  RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE OR REPLACE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE PROCEDURE public.handle_new_user();
