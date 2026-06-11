-- =================================================================================
-- MODULE 3: FITNESS & MOMENTUM ENGINE
-- =================================================================================

-- Create the `fitness_scores` table
CREATE TABLE public.fitness_scores (
    user_id UUID PRIMARY KEY REFERENCES public.profiles(id) ON DELETE CASCADE,
    base_fitness INTEGER NOT NULL DEFAULT 10,
    momentum_multiplier NUMERIC NOT NULL DEFAULT 1.0,
    last_calculated TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc', now()) NOT NULL
);

-- Enable RLS on fitness_scores
ALTER TABLE public.fitness_scores ENABLE ROW LEVEL SECURITY;

-- Fitness Scores RLS Policies
CREATE POLICY "Users can view their own fitness score" 
ON public.fitness_scores FOR SELECT 
USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own fitness score" 
ON public.fitness_scores FOR INSERT 
WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own fitness score" 
ON public.fitness_scores FOR UPDATE 
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);
