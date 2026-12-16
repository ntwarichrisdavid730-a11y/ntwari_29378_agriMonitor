
-- Name: NTWARI CHRIS DAVID 
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Purpose: Check weekdays and public holidays

CREATE OR REPLACE FUNCTION FN_CHECK_RESTRICTED_DAY (
    P_CHECK_DATE IN DATE
) RETURN VARCHAR2
IS
    V_HOLIDAY_COUNT NUMBER;
BEGIN
    IF P_CHECK_DATE IS NULL THEN
        RAISE_APPLICATION_ERROR(-20051, 'Check date cannot be NULL.');
    END IF;

    SELECT COUNT(*)
    INTO V_HOLIDAY_COUNT
    FROM HOLIDAYS
    WHERE TRUNC(HOLIDAY_DATE) = TRUNC(P_CHECK_DATE);

    IF V_HOLIDAY_COUNT > 0 THEN
        RETURN 'HOLIDAY';
    ELSIF TO_CHAR(P_CHECK_DATE, 'DY',
                  'NLS_DATE_LANGUAGE=ENGLISH')
          IN ('MON', 'TUE', 'WED', 'THU', 'FRI') THEN
        RETURN 'WEEKDAY';
    ELSE
        RETURN 'WEEKEND';
    END IF;

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20052, 'Invalid date value.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20053,
            'Unable to check restricted day: ' || SQLERRM
        );
END;
/
