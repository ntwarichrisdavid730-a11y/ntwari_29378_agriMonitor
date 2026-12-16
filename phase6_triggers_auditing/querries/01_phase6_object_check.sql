-- Name: NTWARI CHRIS DAVID 
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Purpose: Check existing Phase VI objects

SELECT TABLE_NAME
FROM USER_TABLES
WHERE TABLE_NAME IN (
    'HOLIDAYS',
    'AUDIT_LOG'
)
ORDER BY TABLE_NAME;