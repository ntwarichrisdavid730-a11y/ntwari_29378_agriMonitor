-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase: VII
-- Purpose: Inspect CROP_LOSS table columns

SELECT
    COLUMN_ID,
    COLUMN_NAME,
    DATA_TYPE
FROM USER_TAB_COLUMNS
WHERE TABLE_NAME = 'CROP_LOSS'
ORDER BY COLUMN_ID;