-- Verify total imported records
SELECT COUNT(*) AS total_staging_records
FROM STG_CROP_RAW;

-- Preview the first 10 imported records
SELECT *
FROM STG_CROP_RAW
FETCH FIRST 10 ROWS ONLY;

SELECT
    ID,
    SEGMENT_ID,
    S1Q1,
    S1Q2,
    S1Q3,
    S1Q4,
    S1Q6,
    S1Q7
FROM STG_CROP_RAW
FETCH FIRST 10 ROWS ONLY;