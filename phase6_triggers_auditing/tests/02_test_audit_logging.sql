-- Name: NTWARI CHRIS DAVID 
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Purpose: Test audit logging procedure

SET SERVEROUTPUT ON;

BEGIN
    PRC_WRITE_AUDIT_LOG(
        'FARMER_CROP',
        'INSERT',
        'ALLOWED'
    );

    DBMS_OUTPUT.PUT_LINE('Audit entry created successfully.');
END;
/

SELECT USER_NAME, TABLE_NAME, OPERATION, RESULT, EVENT_DATE
FROM AUDIT_LOG
WHERE TABLE_NAME = 'FARMER_CROP'
ORDER BY AUDIT_ID DESC
FETCH FIRST 1 ROW ONLY;