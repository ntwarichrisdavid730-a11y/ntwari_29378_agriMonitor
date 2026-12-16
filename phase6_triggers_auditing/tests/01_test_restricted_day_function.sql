
-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Purpose: Test weekday, weekend and holiday function

SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Weekday: ' ||
        FN_CHECK_RESTRICTED_DAY(DATE '2027-01-05')
    );

    DBMS_OUTPUT.PUT_LINE(
        'Weekend: ' ||
        FN_CHECK_RESTRICTED_DAY(DATE '2027-01-03')
    );

    DBMS_OUTPUT.PUT_LINE(
        'Holiday: ' ||
        FN_CHECK_RESTRICTED_DAY(DATE '2027-02-01')
    );
END;
/

