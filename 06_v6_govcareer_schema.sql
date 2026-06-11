-- ============================================================
-- V6 GOVCAREER OS — UNIVERSAL CAREER DATABASE + PERSONAL INTELLIGENCE
-- Run AFTER 03_v5_relational_schema.sql
-- ============================================================
BEGIN;

-- ────────────────────────────────────────────────────────────
-- 1. CANONICAL RECRUITMENTS TABLE
--    Extends v5_jobs with sector/state/timeline fields.
--    This is GLOBAL STATE — visible to every user, no auth required.
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS recruitments (
    id                      UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    -- Core identity
    title                   VARCHAR(300) NOT NULL,
    short_title             VARCHAR(100),                -- e.g., "SSC CGL 2027"
    recruiting_body         VARCHAR(200) NOT NULL,       -- e.g., "Staff Selection Commission"
    recruiting_body_abbr    VARCHAR(30),                 -- e.g., "SSC"

    -- Taxonomy
    sector_key              VARCHAR(50) NOT NULL,        -- 'railway' | 'banking' | 'ssc' | 'upsc' | etc.
    state_scope             VARCHAR(100) DEFAULT 'All India', -- 'All India' | 'Uttar Pradesh' | etc.
    recruitment_type        VARCHAR(50) DEFAULT 'Direct Recruitment', -- 'Direct Recruitment' | 'Deputation' | 'Apprenticeship' | 'Fellowship'

    -- Status lifecycle
    recruitment_status      VARCHAR(50) NOT NULL DEFAULT 'Notification Released',
    -- Allowed: 'Upcoming' | 'Notification Released' | 'Applications Open' | 'Applications Closed'
    --          | 'Admit Card Released' | 'Exam Scheduled' | 'Result Declared' | 'Final Result'

    -- Timeline — each date is nullable (not all recruitments have all stages)
    notification_date       DATE,
    application_start_date  DATE,
    application_last_date   DATE,
    form_correction_date    DATE,
    admit_card_date         DATE,
    exam_date               DATE,
    result_date             DATE,
    document_verification_date DATE,
    joining_date            DATE,

    -- Vacancy summary (denormalized for fast reads)
    total_vacancies         INT DEFAULT 0,
    vacancy_ur              INT DEFAULT 0,
    vacancy_obc             INT DEFAULT 0,
    vacancy_sc              INT DEFAULT 0,
    vacancy_st              INT DEFAULT 0,
    vacancy_ews             INT DEFAULT 0,
    vacancy_pwd             INT DEFAULT 0,

    -- Eligibility summary
    min_age                 INT DEFAULT 18,
    max_age                 INT DEFAULT 35,
    required_qualification  VARCHAR(200),                -- '10th Pass' | '12th Pass' | 'Graduate' | 'B.Tech' | 'MBBS' | etc.
    qualification_key       VARCHAR(50),                 -- '10th' | '12th' | 'iti' | 'grad' | 'btech' | 'mbbs' | 'law' | 'ca' | 'pg' | 'phd'

    -- Pay
    pay_scale               VARCHAR(200),                -- 'Level 2 (₹19,900 – ₹63,200)'
    pay_matrix_level        INT,

    -- Source & trust
    notification_pdf_url    TEXT,
    official_portal_url     TEXT NOT NULL,
    source_url              TEXT,                        -- where we scraped/fetched from
    data_confidence_score   SMALLINT DEFAULT 100 CHECK (data_confidence_score BETWEEN 0 AND 100),
    notification_version    SMALLINT DEFAULT 1,          -- increments on corrections/updates
    is_verified             BOOLEAN DEFAULT false,       -- manually verified by admin

    -- Search
    search_vector           TSVECTOR,                   -- populated by trigger for full-text search

    -- Competition
    competition_index       VARCHAR(30) DEFAULT 'Moderate',
    -- 'Very High' | 'High' | 'Moderate' | 'Low'

    -- Audit
    published_at            TIMESTAMPTZ DEFAULT NOW(),
    updated_at              TIMESTAMPTZ DEFAULT NOW(),
    created_by              UUID,                        -- admin user who created/imported
    is_active               BOOLEAN DEFAULT true
);

-- Full-text search trigger
CREATE OR REPLACE FUNCTION update_recruitment_search_vector()
RETURNS TRIGGER AS $$
BEGIN
    NEW.search_vector := to_tsvector('english',
        coalesce(NEW.title, '') || ' ' ||
        coalesce(NEW.recruiting_body, '') || ' ' ||
        coalesce(NEW.recruiting_body_abbr, '') || ' ' ||
        coalesce(NEW.sector_key, '') || ' ' ||
        coalesce(NEW.state_scope, '') || ' ' ||
        coalesce(NEW.required_qualification, '')
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_recruitment_search
BEFORE INSERT OR UPDATE ON recruitments
FOR EACH ROW EXECUTE FUNCTION update_recruitment_search_vector();

-- ────────────────────────────────────────────────────────────
-- 2. CAREER EVENTS — Immutable Append-Only Log
--    PERSONAL STATE — every user action on a recruitment.
--    This is the source of truth for career timelines.
--    RLS: SELECT own rows only. INSERT via Edge Function only (service role).
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS career_events (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id             UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    recruitment_id      UUID REFERENCES recruitments(id) ON DELETE SET NULL,

    event_type          VARCHAR(50) NOT NULL,
    -- TRACKED | UNTRACKED | APPLIED | FORM_SUBMITTED | FEE_PAID
    -- ADMIT_CARD_DOWNLOADED | EXAM_TAKEN | RESULT_CHECKED
    -- DOCUMENT_VERIFIED | OFFER_RECEIVED | JOINED

    payload             JSONB DEFAULT '{}',
    -- Flexible: { "score": 142, "rank": 1204, "category": "OBC", "notes": "..." }

    source              VARCHAR(20) DEFAULT 'USER',
    -- 'USER' = user action | 'SYSTEM' = automated (e.g., admit card released)

    occurred_at         TIMESTAMPTZ NOT NULL DEFAULT NOW()
    -- NOTE: No updated_at — this table is append-only. Never UPDATE or DELETE.
);

-- RLS
ALTER TABLE career_events ENABLE ROW LEVEL SECURITY;

CREATE POLICY career_events_select_own ON career_events
    FOR SELECT USING (auth.uid() = user_id);

-- No INSERT policy from client — only service role (Edge Function) can insert.

CREATE INDEX IF NOT EXISTS idx_career_events_user ON career_events(user_id, occurred_at DESC);
CREATE INDEX IF NOT EXISTS idx_career_events_recruitment ON career_events(recruitment_id);
CREATE INDEX IF NOT EXISTS idx_career_events_type ON career_events(event_type);

-- ────────────────────────────────────────────────────────────
-- 3. CAREER GRAPH — User's Personal Intelligence State
--    Stores tracked sectors, prep streams, career goals.
--    Recomputed from career_events by the graph engine.
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS career_graph (
    id                      UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id                 UUID UNIQUE NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,

    -- Sector interest (derived from event frequency + recency)
    tracked_sectors         TEXT[] DEFAULT '{}',          -- ['railway', 'banking', 'ssc']
    sector_interest_scores  JSONB DEFAULT '{}',           -- { "railway": 85, "banking": 70 }

    -- Preparation
    preparation_streams     TEXT[] DEFAULT '{}',          -- ['SSC CGL', 'IBPS PO']
    exam_attempts           JSONB[] DEFAULT '{}',
    -- [{ "exam": "SSC CGL 2024", "tier": "Tier-1", "score": 142, "rank": 1204, "date": "2024-09-01" }]

    -- Goals
    career_goals            TEXT[] DEFAULT '{}',          -- ['IAS', 'SBI PO', 'SSC CGL']

    -- Graph health
    last_computed_at        TIMESTAMPTZ DEFAULT NOW(),
    total_events_processed  INT DEFAULT 0,

    -- Audit
    created_at              TIMESTAMPTZ DEFAULT NOW(),
    updated_at              TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE career_graph ENABLE ROW LEVEL SECURITY;

CREATE POLICY career_graph_select_own ON career_graph
    FOR SELECT USING (auth.uid() = user_id);
-- UPDATE via Edge Function (service role) only.

-- ────────────────────────────────────────────────────────────
-- 4. NOTIFICATION OUTBOX — 3-Tier Dispatch Queue
--    Edge Function reads this and dispatches via FCM.
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS notification_outbox (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id             UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    recruitment_id      UUID REFERENCES recruitments(id) ON DELETE SET NULL,

    tier                SMALLINT NOT NULL CHECK (tier IN (1, 2, 3)),
    -- 1 = CRITICAL (deadline tomorrow, admit card, result)
    -- 2 = IMPORTANT (new notification from tracked sector)
    -- 3 = DISCOVERY (recommendation, trending)

    title               VARCHAR(200) NOT NULL,
    body                TEXT NOT NULL,
    deep_link_path      VARCHAR(200),                   -- e.g., '/job_detail?id=uuid'
    image_url           TEXT,
    extra_payload       JSONB DEFAULT '{}',

    -- Scheduling
    scheduled_for       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    not_before          TIMESTAMPTZ,                    -- quiet hours enforcement
    not_after           TIMESTAMPTZ,                    -- expiry (stale notifications never sent)

    -- Dispatch state
    status              VARCHAR(20) DEFAULT 'pending',
    -- 'pending' | 'sent' | 'failed' | 'expired' | 'suppressed'
    sent_at             TIMESTAMPTZ,
    failure_reason      TEXT,
    attempt_count       SMALLINT DEFAULT 0,

    created_at          TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE notification_outbox ENABLE ROW LEVEL SECURITY;

-- Users can only read their own notifications (for in-app inbox)
CREATE POLICY notification_outbox_select_own ON notification_outbox
    FOR SELECT USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_notif_status ON notification_outbox(status, scheduled_for) WHERE status = 'pending';
CREATE INDEX IF NOT EXISTS idx_notif_user ON notification_outbox(user_id, tier);

-- ────────────────────────────────────────────────────────────
-- 5. RECRUITMENT AUDIT LOG — Immutable Data Change Trail
--    Every update to a recruitment is recorded here.
--    Cannot be deleted. Used for trust + admin accountability.
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS recruitment_audit_log (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    recruitment_id      UUID NOT NULL REFERENCES recruitments(id) ON DELETE CASCADE,
    changed_by          UUID,                           -- admin user UUID (NULL if automated)
    change_source       VARCHAR(50) DEFAULT 'ADMIN',
    -- 'ADMIN' | 'SCRAPER' | 'EDGE_FUNCTION' | 'MIGRATION'

    field_name          VARCHAR(100) NOT NULL,
    old_value           TEXT,
    new_value           TEXT,
    change_reason       TEXT,

    changed_at          TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Audit log is read-only for all clients
ALTER TABLE recruitment_audit_log ENABLE ROW LEVEL SECURITY;
-- No SELECT policy for regular users — admin panel only via service role.

-- Trigger: auto-log recruitment updates
CREATE OR REPLACE FUNCTION log_recruitment_update()
RETURNS TRIGGER AS $$
BEGIN
    -- Log title changes
    IF OLD.title IS DISTINCT FROM NEW.title THEN
        INSERT INTO recruitment_audit_log(recruitment_id, change_source, field_name, old_value, new_value)
        VALUES (NEW.id, 'SYSTEM', 'title', OLD.title, NEW.title);
    END IF;
    -- Log status changes
    IF OLD.recruitment_status IS DISTINCT FROM NEW.recruitment_status THEN
        INSERT INTO recruitment_audit_log(recruitment_id, change_source, field_name, old_value, new_value)
        VALUES (NEW.id, 'SYSTEM', 'recruitment_status', OLD.recruitment_status, NEW.recruitment_status);
    END IF;
    -- Log total_vacancies changes
    IF OLD.total_vacancies IS DISTINCT FROM NEW.total_vacancies THEN
        INSERT INTO recruitment_audit_log(recruitment_id, change_source, field_name, old_value, new_value)
        VALUES (NEW.id, 'SYSTEM', 'total_vacancies', OLD.total_vacancies::TEXT, NEW.total_vacancies::TEXT);
    END IF;
    -- Log exam_date changes
    IF OLD.exam_date IS DISTINCT FROM NEW.exam_date THEN
        INSERT INTO recruitment_audit_log(recruitment_id, change_source, field_name, old_value, new_value)
        VALUES (NEW.id, 'SYSTEM', 'exam_date', OLD.exam_date::TEXT, NEW.exam_date::TEXT);
    END IF;
    -- Bump notification_version on any substantive change
    NEW.notification_version := OLD.notification_version + 1;
    NEW.updated_at := NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_recruitment_audit
BEFORE UPDATE ON recruitments
FOR EACH ROW EXECUTE FUNCTION log_recruitment_update();

-- ────────────────────────────────────────────────────────────
-- 6. MATERIALIZED VIEW — FAST JOB FEED
--    Pre-computed view for dashboard reads.
--    Refresh every 15 minutes via pg_cron or Edge Function cron.
-- ────────────────────────────────────────────────────────────
CREATE MATERIALIZED VIEW IF NOT EXISTS mv_recruitment_feed AS
SELECT
    r.id,
    r.title,
    r.short_title,
    r.recruiting_body,
    r.recruiting_body_abbr,
    r.sector_key,
    r.state_scope,
    r.recruitment_status,
    r.application_last_date,
    r.exam_date,
    r.total_vacancies,
    r.min_age,
    r.max_age,
    r.qualification_key,
    r.required_qualification,
    r.pay_scale,
    r.competition_index,
    r.notification_pdf_url,
    r.official_portal_url,
    r.data_confidence_score,
    r.is_verified,
    r.published_at,
    r.updated_at,
    -- Days until deadline (computed)
    CASE
        WHEN r.application_last_date IS NULL THEN NULL
        ELSE (r.application_last_date - CURRENT_DATE)
    END AS days_until_deadline,
    -- Is urgent (≤ 7 days)
    CASE
        WHEN r.application_last_date IS NOT NULL
             AND (r.application_last_date - CURRENT_DATE) BETWEEN 0 AND 7 THEN true
        ELSE false
    END AS is_urgent
FROM recruitments r
WHERE r.is_active = true
  AND r.recruitment_status NOT IN ('Final Result')
ORDER BY
    CASE WHEN r.recruitment_status = 'Applications Open' THEN 0 ELSE 1 END,
    r.application_last_date ASC NULLS LAST,
    r.published_at DESC;

CREATE UNIQUE INDEX IF NOT EXISTS idx_mv_feed_id ON mv_recruitment_feed(id);
CREATE INDEX IF NOT EXISTS idx_mv_feed_sector ON mv_recruitment_feed(sector_key);
CREATE INDEX IF NOT EXISTS idx_mv_feed_state ON mv_recruitment_feed(state_scope);
CREATE INDEX IF NOT EXISTS idx_mv_feed_qual ON mv_recruitment_feed(qualification_key);
CREATE INDEX IF NOT EXISTS idx_mv_feed_urgent ON mv_recruitment_feed(is_urgent) WHERE is_urgent = true;

-- ────────────────────────────────────────────────────────────
-- 7. SEED — Representative Indian Government Jobs
--    Covers all 13 sectors shown in the dashboard.
-- ────────────────────────────────────────────────────────────
INSERT INTO recruitments (
    title, short_title, recruiting_body, recruiting_body_abbr,
    sector_key, state_scope, recruitment_status,
    application_start_date, application_last_date, exam_date,
    total_vacancies, vacancy_ur, vacancy_obc, vacancy_sc, vacancy_st, vacancy_ews,
    min_age, max_age, qualification_key, required_qualification,
    pay_scale, pay_matrix_level, competition_index,
    official_portal_url, data_confidence_score, is_verified
) VALUES
-- RAILWAY
('Assistant Loco Pilot (ALP) & Technician', 'RRB ALP 2025', 'Railway Recruitment Board', 'RRB', 'railway', 'All India', 'Applications Open', '2025-06-01', '2025-07-22', '2025-09-14', 5696, 2394, 1534, 853, 426, 489, 18, 28, 'iti', 'ITI / Diploma (Relevant Trade)', 'Level 2 (₹19,900 – ₹63,200)', 2, 'Very High', 'https://www.rrbapply.gov.in/', 98, true),
('NTPC Graduate Level Posts', 'RRB NTPC 2025', 'Railway Recruitment Board', 'RRB', 'railway', 'All India', 'Notification Released', '2025-09-01', '2025-10-31', '2026-01-15', 11558, 4766, 3117, 1734, 867, 1074, 18, 36, 'grad', 'Graduate (Any Stream)', 'Level 2-6 (₹19,900 – ₹35,400)', 5, 'Very High', 'https://www.rrbapply.gov.in/', 95, true),

-- BANKING
('Probationary Officer (PO)', 'IBPS PO 2025', 'Institute of Banking Personnel Selection', 'IBPS', 'banking', 'All India', 'Applications Open', '2025-08-01', '2025-08-21', '2025-10-04', 3049, 1244, 822, 457, 229, 297, 20, 30, 'grad', 'Graduate (Any Stream)', '₹36,000 – ₹63,840 (incl. DA & HRA)', NULL, 'High', 'https://www.ibps.in/', 98, true),
('SBI Probationary Officer', 'SBI PO 2025', 'State Bank of India', 'SBI', 'banking', 'All India', 'Upcoming', NULL, '2025-09-15', '2025-11-02', 2000, 840, 540, 300, 150, 170, 21, 30, 'grad', 'Graduate (Any Stream)', '₹41,960 – ₹85,490 (incl. all allowances)', NULL, 'Very High', 'https://bank.sbi/careers', 90, false),
('Clerk (CWE Clerk XV)', 'IBPS Clerk 2025', 'Institute of Banking Personnel Selection', 'IBPS', 'banking', 'All India', 'Upcoming', NULL, '2025-10-15', '2025-12-06', 6128, 2534, 1655, 919, 460, 560, 20, 28, 'grad', 'Graduate (Any Stream)', '₹17,900 – ₹47,920', NULL, 'Very High', 'https://www.ibps.in/', 88, false),

-- SSC
('Combined Graduate Level (CGL)', 'SSC CGL 2027', 'Staff Selection Commission', 'SSC', 'ssc', 'All India', 'Applications Open', '2025-06-24', '2025-07-24', '2025-09-13', 17727, 7264, 4782, 2659, 1330, 1692, 18, 32, 'grad', 'Graduate (Any Stream)', 'Grade Pay ₹4,200 – ₹4,800 (Varies by Post)', NULL, 'Very High', 'https://ssc.gov.in/', 99, true),
('Combined Higher Secondary Level (CHSL)', 'SSC CHSL 2025', 'Staff Selection Commission', 'SSC', 'ssc', 'All India', 'Notification Released', '2025-07-20', '2025-08-18', '2025-10-20', 3712, 1524, 1002, 558, 279, 349, 18, 27, '12th', '12th Pass (Any Stream)', 'Grade Pay ₹1,900 – ₹2,400', NULL, 'High', 'https://ssc.gov.in/', 97, true),
('Multi-Tasking Staff (MTS)', 'SSC MTS 2025', 'Staff Selection Commission', 'SSC', 'ssc', 'All India', 'Applications Open', '2025-05-15', '2025-06-30', '2025-08-15', 8326, 3416, 2248, 1250, 625, 787, 18, 25, '10th', '10th Pass (Matric)', 'Grade Pay ₹1,800', NULL, 'High', 'https://ssc.gov.in/', 99, true),

-- UPSC
('Civil Services Examination (IAS/IPS/IFS)', 'UPSC CSE 2025', 'Union Public Service Commission', 'UPSC', 'upsc', 'All India', 'Exam Scheduled', '2025-01-22', '2025-02-11', '2025-05-25', 979, 401, 263, 147, 74, 94, 21, 32, 'grad', 'Graduate (Any Stream / Any University)', 'Pay Matrix Level 10-13 (₹56,100 – ₹2,25,000)', NULL, 'Very High', 'https://upsc.gov.in/', 100, true),
('Engineering Services Examination', 'UPSC ESE 2025', 'Union Public Service Commission', 'UPSC', 'upsc', 'All India', 'Result Declared', '2024-09-18', '2024-10-08', '2025-02-09', 167, 79, 45, 25, 11, 7, 21, 30, 'btech', 'B.Tech / BE (Civil / Mechanical / Electrical / Electronics)', 'Pay Matrix Level 10 (₹56,100)', NULL, 'Very High', 'https://upsc.gov.in/', 100, true),

-- DEFENCE
('Agniveer (Army)', 'Agniveer Army 2025', 'Indian Army', 'Army', 'defense', 'All India', 'Upcoming', NULL, '2025-08-01', '2025-10-01', 25000, 10250, 6750, 3750, 1875, 2375, 17, 23, '12th', '10th / 12th Pass (Stream-dependent)', '₹30,000 – ₹40,000 per month + Seva Nidhi Package', NULL, 'High', 'https://joinindianarmy.nic.in/', 92, true),
('NDA & NA Examination (I)', 'UPSC NDA 2025', 'Union Public Service Commission', 'UPSC', 'defense', 'All India', 'Applications Open', '2025-05-28', '2025-06-17', '2025-09-14', 404, NULL, NULL, NULL, NULL, NULL, 16, 19, '12th', '12th Pass (PCM for Army/AF, any for Navy)', '₹15,600 – ₹1,12,400 (Cadet Stipend during training)', NULL, 'Very High', 'https://upsc.gov.in/', 100, true),

-- POLICE
('Sub-Inspector (SI) in CAPF / CISF', 'SSC CPO SI 2025', 'Staff Selection Commission', 'SSC', 'police', 'All India', 'Notification Released', '2025-07-01', '2025-07-31', '2025-09-25', 4187, 1716, 1130, 628, 314, 399, 20, 25, 'grad', 'Graduate (Any Stream)', 'Pay Matrix Level 6 (₹35,400 – ₹1,12,400)', NULL, 'Very High', 'https://ssc.gov.in/', 96, true),
('Constable (GD) in CAPFs / NIA / SSF', 'SSC GD 2025', 'Staff Selection Commission', 'SSC', 'police', 'All India', 'Applications Open', '2025-06-15', '2025-07-14', '2025-09-05', 39481, 16188, 10660, 5929, 2964, 3740, 18, 23, '10th', '10th Pass (Matric)', 'Pay Matrix Level 3 (₹21,700 – ₹69,100)', NULL, 'High', 'https://ssc.gov.in/', 98, true),

-- TEACHING
('Central Teacher Eligibility Test (Paper I & II)', 'CTET Dec 2025', 'Central Board of Secondary Education', 'CBSE', 'teaching', 'All India', 'Upcoming', NULL, '2025-10-01', '2025-12-14', NULL, NULL, NULL, NULL, NULL, NULL, 17, 35, 'grad', 'D.El.Ed / B.Ed (as per NCTE norms)', 'Eligibility Certificate (No Age Bar for Qualified Candidates)', NULL, 'High', 'https://ctet.nic.in/', 95, true),

-- STATE PSC
('Deputy Collector / DSP (Group-I Services)', 'APPSC Group-I 2025', 'Andhra Pradesh Public Service Commission', 'APPSC', 'statepsc', 'Andhra Pradesh', 'Applications Open', '2025-06-10', '2025-07-09', '2025-10-12', 78, 32, 21, 12, 6, 7, 18, 42, 'grad', 'Graduate (Any Stream)', 'Pay Scale ₹37,100 – ₹91,450', NULL, 'Very High', 'https://psc.ap.gov.in/', 94, true),
('Combined State / Upper Subordinate Services', 'UPPSC PCS 2025', 'Uttar Pradesh Public Service Commission', 'UPPSC', 'statepsc', 'Uttar Pradesh', 'Notification Released', '2025-07-15', '2025-08-14', '2025-12-07', 220, 90, 59, 33, 17, 21, 21, 40, 'grad', 'Graduate (Any Stream)', 'Pay Scale ₹9,300 – ₹34,800 + GP ₹4,800', NULL, 'Very High', 'https://uppsc.up.nic.in/', 93, true),

-- MEDICAL
('Staff Nurse (Grade II)', 'ESIC Staff Nurse 2025', 'Employees State Insurance Corporation', 'ESIC', 'medical', 'All India', 'Applications Open', '2025-06-01', '2025-06-30', '2025-08-20', 1930, 791, 521, 290, 145, 183, 18, 45, 'grad', 'B.Sc Nursing / GNM + Registration', 'Pay Matrix Level 7 (₹44,900 – ₹1,42,400)', NULL, 'Moderate', 'https://www.esic.gov.in/', 97, true),

-- PSU
('Management Trainee (MT)', 'BHEL MT 2025', 'Bharat Heavy Electricals Limited', 'BHEL', 'psu', 'All India', 'Notification Released', '2025-07-01', '2025-07-31', '2025-09-28', 150, 62, 41, 23, 11, 13, 18, 27, 'btech', 'B.Tech / BE (Mechanical / Electrical / Civil / Electronics)', 'CTC ₹7 – 8 LPA (₹40,000 + DA + benefits)', NULL, 'High', 'https://careers.bhel.in/', 91, true),
('Probationary Officer / Management Trainee', 'IOCL MT 2025', 'Indian Oil Corporation Limited', 'IOCL', 'psu', 'All India', 'Upcoming', NULL, '2025-08-15', '2025-10-25', 467, 192, 126, 70, 35, 44, 26, 30, 'btech', 'B.Tech / BE / MBA / CA / LLB (Post Dependent)', 'CTC ₹11.36 LPA (Starting)', NULL, 'Very High', 'https://iocl.com/careers/', 89, false),

-- RESEARCH
('Junior Research Fellow (JRF) / Senior Research Fellow', 'CSIR NET JRF 2025', 'Council of Scientific & Industrial Research', 'CSIR', 'research', 'All India', 'Applications Open', '2025-05-15', '2025-06-15', '2025-07-20', NULL, NULL, NULL, NULL, NULL, NULL, 21, 28, 'pg', 'Post Graduate (M.Sc or equivalent in Science)', 'JRF: ₹37,000/month | SRF: ₹42,000/month', NULL, 'High', 'https://csirhrdg.res.in/', 99, true),

-- IT / TECH
('Scientific Assistant (IT / Electronics)', 'IMD Sci Asst 2025', 'India Meteorological Department', 'IMD', 'it', 'All India', 'Notification Released', '2025-07-01', '2025-07-31', '2025-09-15', 112, 46, 30, 17, 9, 10, 18, 30, 'btech', 'B.Tech / BE (IT / CS / Electronics / Instrumentation)', 'Pay Matrix Level 7 (₹44,900)', NULL, 'Moderate', 'https://mausam.imd.gov.in/', 88, false),

-- INSURANCE
('Assistant (Generalist)', 'NIA Assistant 2025', 'National Insurance Academy', 'NIA', 'insurance', 'All India', 'Upcoming', NULL, '2025-09-01', '2025-11-09', 300, 123, 81, 45, 23, 28, 21, 30, 'grad', 'Graduate (Any Stream, Min 60% Marks)', 'Pay Scale ₹22,405 – ₹70,805', NULL, 'Moderate', 'https://www.nia.co.in/', 85, false),

-- JUDICIARY
('District Judge (Direct Recruitment)', 'MP HJS 2025', 'Madhya Pradesh High Court', 'MPHC', 'judicial', 'Madhya Pradesh', 'Applications Open', '2025-06-15', '2025-07-15', '2025-10-18', 138, 57, 37, 21, 10, 13, 35, 45, 'law', 'LLB / LLM with minimum 7 years practice', 'Pay Matrix Level 14 (₹1,44,200)', NULL, 'Very High', 'https://mphighcourt.nic.in/', 93, true),

-- POSTAL
('Gramin Dak Sevak (GDS)', 'GDS 2025 Cycle-II', 'Department of Posts', 'DoP', 'postal', 'All India', 'Applications Open', '2025-06-01', '2025-06-30', NULL, 21413, 8780, 5781, 3212, 1606, 2034, 18, 40, '10th', '10th Pass (Matric, Local Language)', 'TRCA ₹12,000 – ₹14,500 per month', NULL, 'High', 'https://indiapost.gov.in/', 98, true),

-- FOREST / AGRI
('Forest Guard / Forester', 'UKPSC Forest Guard 2025', 'Uttarakhand Public Service Commission', 'UKPSC', 'forest', 'Uttarakhand', 'Notification Released', '2025-07-10', '2025-08-09', '2025-10-25', 894, 367, 241, 134, 67, 85, 18, 28, '12th', '12th Pass (Science Preferred)', 'Pay Scale ₹5,200 – ₹20,200 + GP ₹2,000', NULL, 'Moderate', 'https://psc.uk.gov.in/', 87, false),

-- MUNICIPAL / URBAN LOCAL BODIES
('Junior Engineer (Civil / Electrical / Mechanical)', 'DSSB JE 2025', 'Delhi Subordinate Services Selection Board', 'DSSSB', 'municipal', 'Delhi', 'Applications Open', '2025-06-20', '2025-07-19', '2025-09-20', 1074, 441, 290, 161, 81, 101, 18, 30, 'btech', 'B.Tech / BE / Diploma (3-year) in Relevant Engineering', 'Pay Matrix Level 6 (₹35,400 – ₹1,12,400)', NULL, 'High', 'https://dsssb.delhi.gov.in/', 91, true);

-- Refresh the materialized view with seed data
REFRESH MATERIALIZED VIEW mv_recruitment_feed;

COMMIT;
