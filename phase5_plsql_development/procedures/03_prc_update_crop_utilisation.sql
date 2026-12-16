
-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase V: PL/SQL Development
-- Procedure: Update crop utilisation

CREATE OR REPLACE PROCEDURE PRC_UPDATE_CROP_UTILISATION (
    P_FARMER_CROP_ID IN CROP_UTILISATION.FARMER_CROP_ID%TYPE,
    P_USE_TYPE_ID IN CROP_UTILISATION.USE_TYPE_ID%TYPE,
    P_NEW_QTY IN CROP_UTILISATION.QTY_KG%TYPE,
    P_PREVIOUS_QTY OUT CROP_UTILISATION.QTY_KG%TYPE
)
AS
    V_PREVIOUS_QTY CROP_UTILISATION.QTY_KG%TYPE;
BEGIN
    IF P_NEW_QTY IS NULL OR P_NEW_QTY < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20007,
            'Utilisation quantity must be zero or greater.'
        );
    END IF;

    SELECT MAX(QTY_KG)
    INTO V_PREVIOUS_QTY
    FROM CROP_UTILISATION
    WHERE FARMER_CROP_ID = P_FARMER_CROP_ID
      AND USE_TYPE_ID = P_USE_TYPE_ID;

    MERGE INTO CROP_UTILISATION cu
    USING (
        SELECT P_FARMER_CROP_ID AS FC_ID,
               P_USE_TYPE_ID AS UT_ID,
               P_NEW_QTY AS NEW_QTY
        FROM DUAL
    ) src
    ON (
        cu.FARMER_CROP_ID = src.FC_ID
        AND cu.USE_TYPE_ID = src.UT_ID
    )
    WHEN MATCHED THEN
        UPDATE SET cu.QTY_KG = src.NEW_QTY
    WHEN NOT MATCHED THEN
        INSERT (FARMER_CROP_ID, USE_TYPE_ID, QTY_KG)
        VALUES (src.FC_ID, src.UT_ID, src.NEW_QTY);

    P_PREVIOUS_QTY := V_PREVIOUS_QTY;

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20008, 'Invalid utilisation quantity.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20009,
            'Unable to update crop utilisation: ' || SQLERRM
        );
END;
/
