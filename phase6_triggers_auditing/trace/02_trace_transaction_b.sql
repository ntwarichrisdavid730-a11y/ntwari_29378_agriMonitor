-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Purpose: Trace Transaction B for performance comparison


BEGIN
    DBMS_SESSION.SESSION_TRACE_ENABLE(
        waits => TRUE,
        binds => TRUE
    );
END;
/

SELECT
    FARMER_CROP_ID,
    TOTAL_HARVEST_KG
FROM FARMER_CROP
WHERE TOTAL_HARVEST_KG > 100
ORDER BY TOTAL_HARVEST_KG DESC;

BEGIN
    DBMS_SESSION.SESSION_TRACE_DISABLE;
END;
/