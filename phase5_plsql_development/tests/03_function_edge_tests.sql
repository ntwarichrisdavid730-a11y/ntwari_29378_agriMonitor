-- Name: NTWARI CHRIS DAVID 
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase V: Function edge-case tests

-- Test 1: Existing farmer-crop record with no crop-loss records.
SET SERVEROUTPUT ON;

SELECT
    FC.FARMER_CROP_ID,
    FN_TOTAL_CROP_LOSS(FC.FARMER_CROP_ID) AS TOTAL_LOSS_KG
FROM FARMER_CROP FC
WHERE NOT EXISTS (
    SELECT 1
    FROM CROP_LOSS CL
    WHERE CL.FARMER_CROP_ID = FC.FARMER_CROP_ID
)
AND ROWNUM = 1;

-- Test 2: Existing crop with a zero or NULL harvest quantity.
SELECT
    FARMER_CROP_ID,
    FN_LOSS_PERCENTAGE(FARMER_CROP_ID) AS LOSS_PERCENTAGE
FROM FARMER_CROP
WHERE NVL(TOTAL_HARVEST_KG, 0) = 0
AND ROWNUM = 1;

-- Test 3: NULL crop ID.
BEGIN
    DBMS_OUTPUT.PUT_LINE(FN_CROP_NAME(NULL));
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 3 passed: ' || SQLERRM);
END;
/