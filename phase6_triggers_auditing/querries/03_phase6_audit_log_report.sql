-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Purpose: Display Phase VI audit records

SELECT
    AUDIT_ID,
    USER_NAME,
    EVENT_DATE,
    TABLE_NAME,
    OPERATION,
    RESULT
FROM AUDIT_LOG
ORDER BY AUDIT_ID DESC;