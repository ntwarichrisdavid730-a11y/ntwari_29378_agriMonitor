-- Name: NTWARI CHRIS DAVID 
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase V: Procedure invalid-input tests

SET SERVEROUTPUT ON;

-- Test 1: Negative production quantity.
DECLARE
    V_PREVIOUS NUMBER;
BEGIN
    PRC_UPDATE_CROP_PRODUCTION(893, -10, V_PREVIOUS);
    DBMS_OUTPUT.PUT_LINE('Test 1 FAILED: Negative production accepted.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 1 passed: ' || SQLERRM);
END;
/

-- Test 2: Negative crop-loss quantity.
DECLARE
    V_QTY NUMBER := -10;
BEGIN
    PRC_RECORD_CROP_LOSS(893, 1, V_QTY);
    DBMS_OUTPUT.PUT_LINE('Test 2 FAILED: Negative loss accepted.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 2 passed: ' || SQLERRM);
END;
/

-- Test 3: Negative utilisation quantity.
DECLARE
    V_PREVIOUS NUMBER;
BEGIN
    PRC_UPDATE_CROP_UTILISATION(893, 1, -5, V_PREVIOUS);
    DBMS_OUTPUT.PUT_LINE('Test 3 FAILED: Negative utilisation accepted.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 3 passed: ' || SQLERRM);
END;
/