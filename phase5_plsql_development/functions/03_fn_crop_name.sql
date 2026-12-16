-- Name: NTWARI CHRIS DAVID 
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase V: PL/SQL Development
-- Function: Retrieve crop name

CREATE OR REPLACE FUNCTION FN_CROP_NAME (
    P_CROP_ID IN CROP.CROP_ID%TYPE
)
RETURN CROP.CROP_NAME%TYPE
AS
    V_CROP_NAME CROP.CROP_NAME%TYPE;
BEGIN
    IF P_CROP_ID IS NULL THEN
        RAISE_APPLICATION_ERROR(-20015, 'Crop ID cannot be null.');
    END IF;

    SELECT CROP_NAME
    INTO V_CROP_NAME
    FROM CROP
    WHERE CROP_ID = P_CROP_ID;

    RETURN V_CROP_NAME;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20016, 'Crop ID was not found.');
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20017, 'Invalid crop ID value.');
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            RAISE;
        END IF;
        RAISE_APPLICATION_ERROR(-20018, 'Unable to retrieve crop name.');
END;
/