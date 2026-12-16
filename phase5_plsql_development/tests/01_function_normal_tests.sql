-- Name: [Your Name]
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase V: PL/SQL Development
-- Function: Calculate total crop loss

CREATE OR REPLACE FUNCTION FN_TOTAL_CROP_LOSS (
    P_FARMER_CROP_ID IN CROP_LOSS.FARMER_CROP_ID%TYPE
)
RETURN NUMBER
AS
    V_TOTAL_LOSS NUMBER;
    V_EXISTS NUMBER;
BEGIN
    IF P_FARMER_CROP_ID IS NULL THEN
        RAISE_APPLICATION_ERROR(-20010, 'Farmer crop ID cannot be null.');
    END IF;

    SELECT COUNT(*)
    INTO V_EXISTS
    FROM FARMER_CROP
    WHERE FARMER_CROP_ID = P_FARMER_CROP_ID;

    IF V_EXISTS = 0 THEN
        RAISE_APPLICATION_ERROR(-20011, 'Farmer crop record not found.');
    END IF;

    SELECT NVL(SUM(QTY_KG), 0)
    INTO V_TOTAL_LOSS
    FROM CROP_LOSS
    WHERE FARMER_CROP_ID = P_FARMER_CROP_ID;

    RETURN V_TOTAL_LOSS;

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20019, 'Invalid farmer crop ID.');
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            RAISE;
        END IF;
        RAISE_APPLICATION_ERROR(-20027, 'Unable to calculate total crop loss.');
END;
/