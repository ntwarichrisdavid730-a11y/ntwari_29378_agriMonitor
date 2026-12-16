-- Name: NTWARI CHRIS DAVID 
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Purpose: Locate the Oracle SQL Trace file

SELECT NAME, VALUE
FROM V$DIAG_INFO
WHERE NAME IN ('Diag Trace', 'Default Trace File')
ORDER BY NAME;