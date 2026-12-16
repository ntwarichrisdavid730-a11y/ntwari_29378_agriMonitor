-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase: VII
-- Purpose: Schedule automatic post-harvest loss alert generation

BEGIN
    DBMS_SCHEDULER.CREATE_JOB(
        JOB_NAME        => 'JOB_GENERATE_LOSS_ALERTS',
        JOB_TYPE        => 'STORED_PROCEDURE',
        JOB_ACTION      => 'SP_GENERATE_LOSS_ALERTS',
        START_DATE      => SYSTIMESTAMP + INTERVAL '1' MINUTE,
        REPEAT_INTERVAL => 'FREQ=HOURLY;INTERVAL=1',
        ENABLED         => TRUE,
        COMMENTS        => 'Automatically generates crop loss alerts hourly'
    );
END;
/