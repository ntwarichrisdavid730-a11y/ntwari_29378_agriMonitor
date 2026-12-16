
-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase V: PL/SQL Development
-- Procedure: Update crop production and return previous value

CREATE OR REPLACE PROCEDURE PRC_UPDATE_CROP_PRODUCTION (
    P_FARMER_CROP_ID IN FARMER_CROP.FARMER_CROP_ID%TYPE,
    P_NEW_TOTAL IN FARMER_CROP.TOTAL_HARVEST_KG%TYPE,
    P_PREVIOUS_TOTAL OUT FARMER_CROP.TOTAL_HARVEST_KG%TYPE
)
AS
BEGIN
    IF P_NEW_TOTAL IS NULL OR P_NEW_TOTAL < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Total crop production must be zero or greater.'
        );
    END IF;

    SELECT TOTAL_HARVEST_KG
    INTO P_PREVIOUS_TOTAL
    FROM FARMER_CROP
    WHERE FARMER_CROP_ID = P_FARMER_CROP_ID;

    UPDATE FARMER_CROP
    SET TOTAL_HARVEST_KG = P_NEW_TOTAL
    WHERE FARMER_CROP_ID = P_FARMER_CROP_ID;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Farmer crop record was not found.'
        );
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'Invalid production value supplied.'
        );
END;
/
