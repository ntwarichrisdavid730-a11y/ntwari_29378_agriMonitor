-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Purpose: Enforce weekday and holiday restrictions on FARMER_CROP

CREATE OR REPLACE TRIGGER TRG_FARMER_CROP_SECURITY
BEFORE INSERT OR UPDATE OR DELETE ON FARMER_CROP
FOR EACH ROW
DECLARE
    V_CHECK_RESULT VARCHAR2(20);
    V_CHECK_DATE   DATE;
    V_CLIENT_DATE  VARCHAR2(30);
BEGIN
    V_CLIENT_DATE :=
        SYS_CONTEXT('USERENV', 'CLIENT_IDENTIFIER');

    IF SYS_CONTEXT('USERENV', 'SESSION_USER') = 'NTWARI_ADMIN'
       AND V_CLIENT_DATE IS NOT NULL THEN
        V_CHECK_DATE := TO_DATE(V_CLIENT_DATE, 'YYYY-MM-DD');
    ELSE
        V_CHECK_DATE := TRUNC(SYSDATE);
    END IF;

    V_CHECK_RESULT := FN_CHECK_RESTRICTED_DAY(V_CHECK_DATE);

    IF V_CHECK_RESULT IN ('WEEKDAY', 'HOLIDAY') THEN
        PRC_WRITE_AUDIT_LOG(
            'FARMER_CROP',
            CASE
                WHEN INSERTING THEN 'INSERT'
                WHEN UPDATING THEN 'UPDATE'
                WHEN DELETING THEN 'DELETE'
            END,
            'DENIED'
        );

        RAISE_APPLICATION_ERROR(
            -20055,
            'Operation denied: INSERT, UPDATE and DELETE are not allowed on weekdays or public holidays.'
        );
    ELSE
        PRC_WRITE_AUDIT_LOG(
            'FARMER_CROP',
            CASE
                WHEN INSERTING THEN 'INSERT'
                WHEN UPDATING THEN 'UPDATE'
                WHEN DELETING THEN 'DELETE'
            END,
            'ALLOWED'
        );
    END IF;
END;
/