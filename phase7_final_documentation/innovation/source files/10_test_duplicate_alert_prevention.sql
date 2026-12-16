-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase: VII
-- Purpose: Test duplicate alert prevention

SET SERVEROUTPUT ON;

BEGIN
    SP_GENERATE_LOSS_ALERTS;
    COMMIT;
END;
/

SELECT COUNT(*) AS TOTAL_ALERTS
FROM LOSS_ALERT;