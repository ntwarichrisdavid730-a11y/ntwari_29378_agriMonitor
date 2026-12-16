-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase: VII
-- Purpose: Generate post-harvest loss alerts

CREATE OR REPLACE PROCEDURE SP_GENERATE_LOSS_ALERTS
IS
    V_THRESHOLD_ID ALERT_THRESHOLD.THRESHOLD_ID%TYPE;
    V_THRESHOLD ALERT_THRESHOLD.MAX_LOSS_PERCENT%TYPE;
BEGIN
    SELECT THRESHOLD_ID, MAX_LOSS_PERCENT
    INTO V_THRESHOLD_ID, V_THRESHOLD
    FROM ALERT_THRESHOLD
    WHERE IS_ACTIVE = 'Y'
    ORDER BY THRESHOLD_ID
    FETCH FIRST 1 ROW ONLY;

    INSERT INTO LOSS_ALERT (
        FARMER_CROP_ID,
        THRESHOLD_ID,
        LOSS_PERCENT,
        ALERT_MESSAGE
    )
    SELECT
        FC.FARMER_CROP_ID,
        V_THRESHOLD_ID,
        ROUND(
            SUM(CL.QTY_KG) /
            NULLIF(FC.TOTAL_HARVEST_KG, 0) * 100,
            2
        ),
        'Post-harvest loss exceeded configured threshold'
    FROM FARMER_CROP FC
    JOIN CROP_LOSS CL
        ON FC.FARMER_CROP_ID = CL.FARMER_CROP_ID
    GROUP BY
        FC.FARMER_CROP_ID,
        FC.TOTAL_HARVEST_KG
    HAVING
        FC.TOTAL_HARVEST_KG > 0
        AND SUM(CL.QTY_KG) /
            FC.TOTAL_HARVEST_KG * 100 >= V_THRESHOLD
        AND NOT EXISTS (
            SELECT 1
            FROM LOSS_ALERT LA
            WHERE LA.FARMER_CROP_ID = FC.FARMER_CROP_ID
              AND LA.THRESHOLD_ID = V_THRESHOLD_ID
        );

    DBMS_OUTPUT.PUT_LINE(
        SQL%ROWCOUNT || ' new loss alerts generated.'
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20070,
            'No active loss threshold is configured.'
        );
END;
/