-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase V: Function invalid-input tests

SET SERVEROUTPUT ON;

-- Test 1: Non-existent farmer-crop ID.
BEGIN
    DBMS_OUTPUT.PUT_LINE(FN_TOTAL_CROP_LOSS(-999999));
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 1 passed: ' || SQLERRM);
END;
/

-- Test 2: Non-existent farmer-crop ID.
BEGIN
    DBMS_OUTPUT.PUT_LINE(FN_LOSS_PERCENTAGE(-999999));
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 2 passed: ' || SQLERRM);
END;
/

-- Test 3: Non-existent crop ID.
BEGIN
    DBMS_OUTPUT.PUT_LINE(FN_CROP_NAME(-999999));
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 3 passed: ' || SQLERRM);
END;
/