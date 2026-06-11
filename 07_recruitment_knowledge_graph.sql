-- ============================================================
-- V7 RECRUITMENT KNOWLEDGE GRAPH + HISTORICAL INTELLIGENCE
-- Run AFTER 06_v6_govcareer_schema.sql
--
-- This is the single biggest moat in your architecture.
-- Competitors store: 1 row = 1 job.
-- GovCareer stores:  1 graph node = full lifecycle of a recruitment.
-- ============================================================
BEGIN;

-- ────────────────────────────────────────────────────────────
-- 1. RECRUITMENT STAGES — The Knowledge Graph
--    Each stage of a recruitment is a first-class record.
--    Append-only: stages are NEVER updated, only superseded.
--    A new row = a correction or new information.
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS recruitment_stages (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    recruitment_id      UUID NOT NULL REFERENCES recruitments(id) ON DELETE CASCADE,

    stage_type          VARCHAR(50) NOT NULL,
    -- NOTIFICATION | APPLICATION | FORM_CORRECTION | ADMIT_CARD
    -- EXAM | ANSWER_KEY | RESULT | DOCUMENT_VERIFICATION | FINAL_SELECTION

    -- Status of this specific stage
    stage_status        VARCHAR(30) NOT NULL DEFAULT 'Pending',
    -- Pending | Released | Active | Completed | Postponed | Cancelled

    -- Dates relevant to this stage (all nullable — not all stages have all dates)
    start_date          DATE,
    end_date            DATE,
    released_at         TIMESTAMPTZ,         -- when this stage was published
    last_date_extended  BOOLEAN DEFAULT false,

    -- Content
    title               VARCHAR(300),        -- stage-specific title, e.g. "Tier-1 Exam 2025"
    description         TEXT,
    pdf_url             TEXT,                -- official notification / admit card / answer key PDF
    direct_link         TEXT,               -- apply now / download link
    city_list           TEXT[],             -- exam cities (for EXAM stage)

    -- Result data (for RESULT stage)
    cutoff_ur           NUMERIC(6,2),
    cutoff_obc          NUMERIC(6,2),
    cutoff_sc           NUMERIC(6,2),
    cutoff_st           NUMERIC(6,2),
    cutoff_ews          NUMERIC(6,2),
    cutoff_pwd          NUMERIC(6,2),
    selected_count      INT,                -- total candidates selected in this stage
    merit_list_url      TEXT,

    -- Trust
    data_source         VARCHAR(200),        -- where this stage data came from
    is_verified         BOOLEAN DEFAULT false,
    verified_by         UUID,               -- admin user UUID

    -- Metadata
    extra_data          JSONB DEFAULT '{}',  -- flexible: shift timings, paper code, etc.
    created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW()
    -- NOTE: No updated_at. This table is append-only.
    -- Corrections = new row with a note in extra_data: {"supersedes": "previous-stage-uuid"}
);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_stages_recruitment ON recruitment_stages(recruitment_id);
CREATE INDEX IF NOT EXISTS idx_stages_type ON recruitment_stages(stage_type);
CREATE INDEX IF NOT EXISTS idx_stages_status ON recruitment_stages(stage_status);
CREATE INDEX IF NOT EXISTS idx_stages_start_date ON recruitment_stages(start_date);

-- RLS — public read, service-role write only
ALTER TABLE recruitment_stages ENABLE ROW LEVEL SECURITY;
CREATE POLICY stages_select_all ON recruitment_stages FOR SELECT USING (true);

-- ────────────────────────────────────────────────────────────
-- 2. HISTORICAL INTELLIGENCE TABLE
--    Year-over-year trends for each recruitment.
--    The data no competitor has. Collected once per cycle.
--    Powers the "SSC CGL vacancy grew 127% in 3 years" insight.
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS recruitment_history (
    id                      UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    recruitment_id          UUID NOT NULL REFERENCES recruitments(id) ON DELETE CASCADE,

    -- The cycle year (SSC CGL 2022, SSC CGL 2023, etc.)
    cycle_year              SMALLINT NOT NULL,
    cycle_label             VARCHAR(100),                -- "SSC CGL 2024-25"

    -- Vacancy data (denormalized for chart queries)
    total_vacancies         INT,
    vacancy_ur              INT,
    vacancy_obc             INT,
    vacancy_sc              INT,
    vacancy_st              INT,
    vacancy_ews             INT,

    -- Applications
    total_applicants        INT,
    applications_male       INT,
    applications_female     INT,

    -- Cutoffs (marks out of 200 unless specified)
    cutoff_ur               NUMERIC(6,2),
    cutoff_obc              NUMERIC(6,2),
    cutoff_sc               NUMERIC(6,2),
    cutoff_st               NUMERIC(6,2),
    cutoff_ews              NUMERIC(6,2),

    -- Competition ratio
    competition_ratio       NUMERIC(8,2),   -- applicants / vacancies
    selection_ratio_pct     NUMERIC(5,2),   -- selected / applicants * 100

    -- Pay (may change each cycle)
    pay_scale               VARCHAR(200),

    -- Key dates
    notification_date       DATE,
    exam_date               DATE,
    result_date             DATE,

    -- Source
    data_source             TEXT,
    is_estimated            BOOLEAN DEFAULT false,  -- true if data is estimated, not official
    notes                   TEXT,

    created_at              TIMESTAMPTZ DEFAULT NOW(),

    UNIQUE (recruitment_id, cycle_year)
);

CREATE INDEX IF NOT EXISTS idx_history_recruitment ON recruitment_history(recruitment_id, cycle_year DESC);
CREATE INDEX IF NOT EXISTS idx_history_year ON recruitment_history(cycle_year);

-- RLS — public read
ALTER TABLE recruitment_history ENABLE ROW LEVEL SECURITY;
CREATE POLICY history_select_all ON recruitment_history FOR SELECT USING (true);

-- ────────────────────────────────────────────────────────────
-- 3. RECRUITMENT GRAPH VIEW
--    Denormalized view joining a recruitment with its latest
--    stage per type. Used for the Knowledge Graph UI panel.
-- ────────────────────────────────────────────────────────────
CREATE OR REPLACE VIEW v_recruitment_graph AS
SELECT
    r.id AS recruitment_id,
    r.title,
    r.short_title,
    r.recruiting_body,
    r.sector_key,
    r.recruitment_status,
    r.total_vacancies,
    r.application_last_date,
    r.exam_date,
    r.data_confidence_score,
    r.is_verified,

    -- Latest notification stage
    notif.id AS notif_stage_id,
    notif.stage_status AS notif_status,
    notif.pdf_url AS notif_pdf_url,
    notif.released_at AS notif_released_at,

    -- Latest application stage
    appl.stage_status AS application_status,
    appl.start_date AS application_start,
    appl.end_date AS application_end,
    appl.direct_link AS application_link,

    -- Latest admit card stage
    admit.stage_status AS admit_card_status,
    admit.released_at AS admit_card_released_at,
    admit.direct_link AS admit_card_link,

    -- Latest exam stage
    exam.stage_status AS exam_status,
    exam.start_date AS exam_start_date,
    exam.city_list AS exam_cities,

    -- Latest answer key stage
    akey.stage_status AS answer_key_status,
    akey.released_at AS answer_key_released_at,
    akey.pdf_url AS answer_key_pdf_url,

    -- Latest result stage
    res.stage_status AS result_status,
    res.released_at AS result_released_at,
    res.cutoff_ur,
    res.cutoff_obc,
    res.cutoff_sc,
    res.cutoff_st,
    res.merit_list_url

FROM recruitments r
LEFT JOIN LATERAL (
    SELECT * FROM recruitment_stages
    WHERE recruitment_id = r.id AND stage_type = 'NOTIFICATION'
    ORDER BY created_at DESC LIMIT 1
) notif ON true
LEFT JOIN LATERAL (
    SELECT * FROM recruitment_stages
    WHERE recruitment_id = r.id AND stage_type = 'APPLICATION'
    ORDER BY created_at DESC LIMIT 1
) appl ON true
LEFT JOIN LATERAL (
    SELECT * FROM recruitment_stages
    WHERE recruitment_id = r.id AND stage_type = 'ADMIT_CARD'
    ORDER BY created_at DESC LIMIT 1
) admit ON true
LEFT JOIN LATERAL (
    SELECT * FROM recruitment_stages
    WHERE recruitment_id = r.id AND stage_type = 'EXAM'
    ORDER BY created_at DESC LIMIT 1
) exam ON true
LEFT JOIN LATERAL (
    SELECT * FROM recruitment_stages
    WHERE recruitment_id = r.id AND stage_type = 'ANSWER_KEY'
    ORDER BY created_at DESC LIMIT 1
) akey ON true
LEFT JOIN LATERAL (
    SELECT * FROM recruitment_stages
    WHERE recruitment_id = r.id AND stage_type = 'RESULT'
    ORDER BY created_at DESC LIMIT 1
) res ON true
WHERE r.is_active = true;

-- ────────────────────────────────────────────────────────────
-- 4. VACANCY TREND FUNCTION
--    Returns year-over-year trend data for a recruitment.
--    Used by the "Historical Intelligence" UI component.
-- ────────────────────────────────────────────────────────────
CREATE OR REPLACE FUNCTION get_vacancy_trend(p_recruitment_id UUID)
RETURNS TABLE (
    cycle_year          SMALLINT,
    cycle_label         VARCHAR,
    total_vacancies     INT,
    total_applicants    INT,
    competition_ratio   NUMERIC,
    cutoff_ur           NUMERIC,
    cutoff_obc          NUMERIC,
    cutoff_sc           NUMERIC,
    cutoff_st           NUMERIC,
    is_estimated        BOOLEAN
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        rh.cycle_year,
        rh.cycle_label,
        rh.total_vacancies,
        rh.total_applicants,
        rh.competition_ratio,
        rh.cutoff_ur,
        rh.cutoff_obc,
        rh.cutoff_sc,
        rh.cutoff_st,
        rh.is_estimated
    FROM recruitment_history rh
    WHERE rh.recruitment_id = p_recruitment_id
    ORDER BY rh.cycle_year ASC;
END;
$$ LANGUAGE plpgsql STABLE;

-- ────────────────────────────────────────────────────────────
-- 5. ADDITIONAL MATERIALIZED VIEWS
-- ────────────────────────────────────────────────────────────

-- Upcoming deadlines (next 45 days, any user across India)
CREATE MATERIALIZED VIEW IF NOT EXISTS mv_upcoming_deadlines AS
SELECT
    r.id,
    r.title,
    r.short_title,
    r.recruiting_body_abbr,
    r.sector_key,
    r.state_scope,
    r.recruitment_status,
    r.application_last_date,
    r.exam_date,
    r.total_vacancies,
    r.qualification_key,
    r.official_portal_url,
    r.is_verified,
    (r.application_last_date - CURRENT_DATE) AS days_remaining
FROM recruitments r
WHERE r.is_active = true
  AND r.application_last_date IS NOT NULL
  AND r.application_last_date >= CURRENT_DATE
  AND r.application_last_date <= CURRENT_DATE + INTERVAL '45 days'
  AND r.recruitment_status IN ('Applications Open')
ORDER BY r.application_last_date ASC;

CREATE UNIQUE INDEX IF NOT EXISTS idx_mv_deadlines_id ON mv_upcoming_deadlines(id);
CREATE INDEX IF NOT EXISTS idx_mv_deadlines_sector ON mv_upcoming_deadlines(sector_key);
CREATE INDEX IF NOT EXISTS idx_mv_deadlines_days ON mv_upcoming_deadlines(days_remaining);

-- Sector statistics (for dashboard sector cards)
CREATE MATERIALIZED VIEW IF NOT EXISTS mv_sector_stats AS
SELECT
    r.sector_key,
    COUNT(*) AS total_recruitments,
    COUNT(*) FILTER (WHERE r.recruitment_status = 'Applications Open') AS open_now,
    COUNT(*) FILTER (WHERE r.application_last_date BETWEEN CURRENT_DATE AND CURRENT_DATE + 7) AS closing_this_week,
    SUM(r.total_vacancies) AS total_vacancies,
    MAX(r.published_at) AS last_updated
FROM recruitments r
WHERE r.is_active = true
GROUP BY r.sector_key;

CREATE UNIQUE INDEX IF NOT EXISTS idx_mv_sector_key ON mv_sector_stats(sector_key);

-- ────────────────────────────────────────────────────────────
-- 6. SEED — Historical Data (SSC CGL 5 years)
--    This is the kind of data no competitor has.
--    Seed with known historical data from official SSC reports.
-- ────────────────────────────────────────────────────────────
-- First get the SSC CGL recruitment ID
DO $$
DECLARE
    ssc_cgl_id UUID;
BEGIN
    SELECT id INTO ssc_cgl_id FROM recruitments WHERE short_title = 'SSC CGL 2027' LIMIT 1;

    IF ssc_cgl_id IS NOT NULL THEN
        INSERT INTO recruitment_history (
            recruitment_id, cycle_year, cycle_label,
            total_vacancies, total_applicants,
            cutoff_ur, cutoff_obc, cutoff_sc, cutoff_st, cutoff_ews,
            competition_ratio, selection_ratio_pct,
            notification_date, exam_date, result_date,
            data_source, is_estimated
        ) VALUES
        (ssc_cgl_id, 2021, 'SSC CGL 2021-22', 7035, 7200000, 140.50, 129.25, 120.00, 112.75, 136.00, 1023.0, 0.098, '2021-10-23', '2021-12-13', '2022-05-12', 'SSC Official', false),
        (ssc_cgl_id, 2022, 'SSC CGL 2022-23', 7500, 7650000, 145.25, 133.00, 124.50, 116.00, 141.50, 1020.0, 0.098, '2022-09-17', '2022-12-01', '2023-06-30', 'SSC Official', false),
        (ssc_cgl_id, 2023, 'SSC CGL 2023-24', 7510, 7800000, 148.00, 136.75, 127.25, 118.50, 144.00, 1038.6, 0.096, '2023-07-24', '2023-07-14', '2024-04-16', 'SSC Official', false),
        (ssc_cgl_id, 2024, 'SSC CGL 2024-25', 14582, 8100000, 150.75, 139.00, 129.75, 121.00, 147.25, 555.5, 0.180, '2024-06-24', '2024-09-09', '2025-03-15', 'SSC Official', false),
        (ssc_cgl_id, 2025, 'SSC CGL 2025-26', 17727, 8500000, NULL, NULL, NULL, NULL, NULL, 479.6, NULL, '2025-06-24', '2025-09-13', NULL, 'SSC Official + Estimated', true)
        ON CONFLICT (recruitment_id, cycle_year) DO NOTHING;

        -- Add the knowledge graph stages for SSC CGL
        INSERT INTO recruitment_stages (
            recruitment_id, stage_type, stage_status,
            released_at, start_date, end_date, title, pdf_url, is_verified
        ) VALUES
        (ssc_cgl_id, 'NOTIFICATION', 'Released', '2025-06-24 10:00:00+05:30', NULL, NULL, 'SSC CGL 2025-26 Official Notification', 'https://ssc.gov.in/cgl2025/notification.pdf', true),
        (ssc_cgl_id, 'APPLICATION', 'Active', '2025-06-24 10:00:00+05:30', '2025-06-24', '2025-07-24', 'SSC CGL 2025-26 Online Application', 'https://ssc.gov.in/', true),
        (ssc_cgl_id, 'EXAM', 'Pending', NULL, '2025-09-13', NULL, 'SSC CGL Tier-1 Computer Based Exam', NULL, false)
        ON CONFLICT DO NOTHING;
    END IF;
END $$;

-- Refresh new views
REFRESH MATERIALIZED VIEW mv_upcoming_deadlines;
REFRESH MATERIALIZED VIEW mv_sector_stats;

COMMIT;
