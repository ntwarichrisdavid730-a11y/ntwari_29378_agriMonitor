-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Purpose: Compound trigger enforcing CROP_LOSS restrictions

CREATE OR REPLACE TRIGGER CT_CROP_LOSS_SECURITY
FOR INSERT OR UPDATE OR DELETE ON CROP_LOSS
COMPOUND TRIGGER

    BEFORE STATEMENT IS
        V_CHECK_RESULT VARCHAR2(20);
        V_OPERATION    VARCHAR2(10);
    BEGIN
        V_CHECK_RESULT :=
            FN_CHECK_RESTRICTED_DAY(TRUNC(SYSDATE));

        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSE
            V_OPERATION := 'DELETE';
        END IF;

        IF V_CHECK_RESULT IN ('WEEKDAY', 'HOLIDAY') THEN
            PRC_WRITE_AUDIT_LOG(
                'CROP_LOSS',
                V_OPERATION,
                'DENIED'
            );

            RAISE_APPLICATION_ERROR(
                -20056,
                'CROP_LOSS operation denied on weekdays or public holidays.'
            );
        ELSE
            PRC_WRITE_AUDIT_LOG(
                'CROP_LOSS',
                V_OPERATION,
                'ALLOWED'
            );
        END IF;
    END BEFORE STATEMENT;

END CT_CROP_LOSS_SECURITY;
/


SELECT COLUMN_ID, COLUMN_NAME, DATA_TYPE
FROM USER_TAB_COLUMNS
WHERE TABLE_NAME = 'CROP_LOSS'
ORDER BY COLUMN_ID;