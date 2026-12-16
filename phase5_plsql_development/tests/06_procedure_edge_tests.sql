-- Name: NTWARI CHRIS DAVID 
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase V: Procedure edge-case tests

SET SERVEROUTPUT ON;

-- Test 1: Update production to zero.
DECLARE
    V_PREVIOUS NUMBER;
BEGIN
    PRC_UPDATE_CROP_PRODUCTION(893, 0, V_PREVIOUS);
    DBMS_OUTPUT.PUT_LINE(
        'Test 1 passed. Previous production: ' || V_PREVIOUS
    );
END;
/

-- Test 2: Record zero crop loss.
DECLARE
    V_QTY NUMBER := 0;
BEGIN
    PRC_RECORD_CROP_LOSS(893, 1, V_QTY);
    DBMS_OUTPUT.PUT_LINE(
        'Test 2 passed. Quantity: ' || V_QTY
    );
END;
/

-- Test 3: Set utilisation to zero.
DECLARE
    V_PREVIOUS NUMBER;
BEGIN
    PRC_UPDATE_CROP_UTILISATION(893, 1, 0, V_PREVIOUS);
    DBMS_OUTPUT.PUT_LINE(
        'Test 3 passed. Previous utilisation: ' || NVL(V_PREVIOUS, 0)
    );
END;
/

ROLLBACK;



SELECT FARMER_CROP_ID, TOTAL_HARVEST_KG
FROM FARMER_CROP
WHERE FARMER_CROP_ID = 893;

SELECT FARMER_CROP_ID, LOSS_STAGE_ID, QTY_KG
FROM CROP_LOSS
WHERE FARMER_CROP_ID = 893
AND LOSS_STAGE_ID = 1;

SELECT FARMER_CROP_ID, USE_TYPE_ID, QTY_KG
FROM CROP_UTILISATION
WHERE FARMER_CROP_ID = 893
AND USE_TYPE_ID = 1;