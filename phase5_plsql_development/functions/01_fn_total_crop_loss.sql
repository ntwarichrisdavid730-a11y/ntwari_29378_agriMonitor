
-- Name: NTWARI CHRIS DAVID 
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
    V_TOTAL_LOSS CROP_LOSS.QTY_KG%TYPE;
BEGIN
    SELECT NVL(SUM(QTY_KG), 0)
    INTO V_TOTAL_LOSS
    FROM CROP_LOSS
    WHERE FARMER_CROP_ID = P_FARMER_CROP_ID;

    RETURN V_TOTAL_LOSS;

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20010, 'Invalid crop loss calculation.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'Unable to calculate total crop loss: ' || SQLERRM
        );
END;
/
