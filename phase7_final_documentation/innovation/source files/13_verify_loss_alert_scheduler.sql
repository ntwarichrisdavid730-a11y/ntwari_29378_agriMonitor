-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase: VII
-- Purpose: Verify automatic alert scheduler

SELECT
    JOB_NAME,
    JOB_TYPE,
    JOB_ACTION,
    REPEAT_INTERVAL,
    ENABLED,
    STATE
FROM USER_SCHEDULER_JOBS
WHERE JOB_NAME = 'JOB_GENERATE_LOSS_ALERTS';