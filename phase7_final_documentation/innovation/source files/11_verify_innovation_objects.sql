-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase: VII
-- Purpose: Verify innovation database objects

SELECT
    OBJECT_NAME,
    OBJECT_TYPE,
    STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME IN (
    'ALERT_THRESHOLD',
    'LOSS_ALERT',
    'SP_GENERATE_LOSS_ALERTS'
)
ORDER BY OBJECT_TYPE, OBJECT_NAME;