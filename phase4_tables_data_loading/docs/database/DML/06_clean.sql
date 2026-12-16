
-- Project: AgriMonitor Rwanda
-- Student ID: 29378
-- Group: Monday (Group I)
-- Task 8: Trim leading and trailing spaces
-- Table: STG_CROP_RAW

SET SERVEROUTPUT ON;

DECLARE
    v_total_trimmed NUMBER := 0;
    v_rows_trimmed  NUMBER;
BEGIN
    FOR c IN (
        SELECT column_name
        FROM user_tab_columns
        WHERE table_name = 'STG_CROP_RAW'
          AND data_type = 'VARCHAR2'
        ORDER BY column_id
    )
    LOOP
        EXECUTE IMMEDIATE
            'UPDATE STG_CROP_RAW
             SET ' || c.column_name || ' = TRIM(' || c.column_name || ')
             WHERE ' || c.column_name || ' IS NOT NULL
             AND ' || c.column_name || ' <> TRIM(' || c.column_name || ')';

        v_rows_trimmed := SQL%ROWCOUNT;
        v_total_trimmed := v_total_trimmed + v_rows_trimmed;
    END LOOP;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE(
        'Total field values trimmed: ' || v_total_trimmed
    );
END;
/


-- Task 8: Standardize farmer-category spelling variations

UPDATE STG_CROP_RAW
SET S1Q7 = 'Large scale farmer as Cooperative/Company/Association'
WHERE S1Q7 = 'Large scale  farmer as Coperative/Company/Association';

UPDATE STG_CROP_RAW
SET S1Q7 = 'Small Scale farmer as Cooperative/Company/Association'
WHERE S1Q7 = 'Small Scale farmer as Coperative/Company/Association,';

COMMIT;

-- Verify standardized categories
SELECT S1Q7, COUNT(*) AS records
FROM STG_CROP_RAW
GROUP BY S1Q7
ORDER BY S1Q7;

