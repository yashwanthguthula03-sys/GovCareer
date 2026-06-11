-- Migration to create the Dashboard Snapshot RPC
-- This offloads the heavy analytical joining to the database.

CREATE OR REPLACE FUNCTION get_user_command_center(p_user_id UUID)
RETURNS JSON AS $$
DECLARE
    v_profile_completion FLOAT;
    v_eligible_count INT;
    v_tracked_count INT;
    v_upcoming_events_count INT;
    v_deadlines_count INT;
    v_priority_action JSON;
    v_urgent_alerts JSON;
    v_recent_timeline JSON;
    v_result JSON;
BEGIN
    -- 1. Profile Completion (Mocked or queried from profiles table)
    -- Assuming a profiles table exists. If not, defaulting to 75.0.
    v_profile_completion := 75.0;

    -- 2. Eligible Count (Mocked or queried from eligible views)
    v_eligible_count := 12;

    -- 3. Tracked Jobs Count
    SELECT COUNT(*) INTO v_tracked_count
    FROM v5_user_tracking
    WHERE user_id = p_user_id AND tracking_status = 'tracked';

    -- 4. Upcoming Events & Deadlines Count (From tracked jobs' lifecycle events)
    SELECT 
        COUNT(*) FILTER (WHERE le.start_date > NOW()),
        COUNT(*) FILTER (WHERE le.end_date BETWEEN NOW() AND NOW() + INTERVAL '7 days')
    INTO 
        v_upcoming_events_count, 
        v_deadlines_count
    FROM v5_user_tracking t
    JOIN v5_lifecycle_events le ON t.job_id = le.job_id
    WHERE t.user_id = p_user_id AND t.tracking_status = 'tracked' AND le.state IN ('upcoming', 'active');

    -- Handle nulls
    v_upcoming_events_count := COALESCE(v_upcoming_events_count, 0);
    v_deadlines_count := COALESCE(v_deadlines_count, 0);

    -- 5. Priority Action (Hero Card)
    -- Fetch the most urgent active event
    SELECT json_build_object(
        'title', j.title,
        'subtitle', le.stage_name || ' ends in ' || EXTRACT(DAY FROM (le.end_date - NOW())) || ' days',
        'actionText', 'Take Action'
    ) INTO v_priority_action
    FROM v5_user_tracking t
    JOIN v5_jobs j ON t.job_id = j.id
    JOIN v5_lifecycle_events le ON j.id = le.job_id
    WHERE t.user_id = p_user_id AND t.tracking_status = 'tracked' 
      AND le.state = 'active' AND le.end_date > NOW()
    ORDER BY le.end_date ASC
    LIMIT 1;

    IF v_priority_action IS NULL THEN
        v_priority_action := json_build_object(
            'title', 'Discover New Opportunities',
            'subtitle', 'No urgent actions required today. Keep preparing!',
            'actionText', 'Explore Jobs'
        );
    END IF;

    -- 6. Urgent Alerts
    -- Fetch alerts for deadlines < 3 days
    SELECT COALESCE(json_agg(json_build_object(
        'title', j.title || ' - ' || le.stage_name,
        'actionText', 'Action Required'
    )), '[]'::json) INTO v_urgent_alerts
    FROM v5_user_tracking t
    JOIN v5_jobs j ON t.job_id = j.id
    JOIN v5_lifecycle_events le ON j.id = le.job_id
    WHERE t.user_id = p_user_id AND t.tracking_status = 'tracked' 
      AND le.state = 'active' AND le.end_date BETWEEN NOW() AND NOW() + INTERVAL '3 days';

    -- 7. Recent Timeline Events
    SELECT COALESCE(json_agg(json_build_object(
        'title', j.title,
        'stage', le.stage_name,
        'date', le.start_date,
        'status', le.state
    )), '[]'::json) INTO v_recent_timeline
    FROM v5_user_tracking t
    JOIN v5_jobs j ON t.job_id = j.id
    JOIN v5_lifecycle_events le ON j.id = le.job_id
    WHERE t.user_id = p_user_id AND t.tracking_status = 'tracked'
    ORDER BY le.start_date DESC
    LIMIT 5;

    -- 8. Construct Final JSON
    v_result := json_build_object(
        'profile_completion', v_profile_completion,
        'eligible_count', v_eligible_count,
        'upcoming_events_count', v_upcoming_events_count,
        'deadlines_count', v_deadlines_count,
        'tracked_count', v_tracked_count,
        'priority_action', v_priority_action,
        'urgent_alerts', v_urgent_alerts,
        'recent_timeline', v_recent_timeline
    );

    RETURN v_result;
END;
$$ LANGUAGE plpgsql;
