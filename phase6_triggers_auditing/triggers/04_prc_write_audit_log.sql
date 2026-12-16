
-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Purpose: Independently record allowed and denied operations

CREATE OR REPLACE PROCEDURE PRC_WRITE_AUDIT_LOG (
    P_TABLE_NAME IN VARCHAR2,
    P_OPERATION  IN VARCHAR2,
    P_RESULT     IN VARCHAR2
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO AUDIT_LOG (
        USER_NAME,
        EVENT_DATE,
        TABLE_NAME,
        OPERATION,
        RESULT
    )
    VALUES (
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSDATE,
        UPPER(P_TABLE_NAME),
        UPPER(P_OPERATION),
        UPPER(P_RESULT)
    );

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(
            -20054,
            'Audit logging failed: ' || SQLERRM
        );
END;
/
