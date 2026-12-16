SELECT S1Q7, COUNT(*) AS records
FROM STG_CROP_RAW
GROUP BY S1Q7
ORDER BY S1Q7;

-- Check for duplicate source IDs
SELECT COUNT(*) AS duplicate_id_groups
FROM (
    SELECT ID
    FROM STG_CROP_RAW
    GROUP BY ID
    HAVING COUNT(*) > 1
);

-- Check missing values in important source columns

SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(ID) AS missing_id,
    COUNT(*) - COUNT(SEGMENT_ID) AS missing_segment_id,
    COUNT(*) - COUNT(S1Q1) AS missing_province,
    COUNT(*) - COUNT(S1Q2) AS missing_district,
    COUNT(*) - COUNT(S1Q3) AS missing_farmer_type,
    COUNT(*) - COUNT(S1Q4) AS missing_farmer_number,
    COUNT(*) - COUNT(CROPCATEGORY) AS missing_crop_category,
    COUNT(*) - COUNT(PLOT_WEIGHT) AS missing_plot_weight
FROM STG_CROP_RAW;

-- Check invalid and non-positive plot weights

SELECT
    COUNT(*) AS total_records,
    SUM(CASE
        WHEN NOT REGEXP_LIKE(TRIM(PLOT_WEIGHT),
             '^[0-9]+([.][0-9]+)?$')
        THEN 1 ELSE 0
    END) AS invalid_numeric_values,
    SUM(CASE
        WHEN REGEXP_LIKE(TRIM(PLOT_WEIGHT),
             '^[0-9]+([.][0-9]+)?$')
         AND TO_NUMBER(TRIM(PLOT_WEIGHT)) <= 0
        THEN 1 ELSE 0
    END) AS non_positive_values
FROM STG_CROP_RAW;

SELECT
    S2Q13_1,
    S2Q13_2,
    S2Q16_1,
    S2Q16_2,
    S2Q19_1,
    S2Q19_2,
    S2Q19_3,
    S2Q20_1,
    S2Q20_2
FROM STG_CROP_RAW
WHERE ROWNUM <= 20;


SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN TRIM(S2Q13_2) IS NOT NULL
        AND NOT REGEXP_LIKE(TRIM(S2Q13_2), '^[0-9]+([.][0-9]+)?$')
        THEN 1 ELSE 0 END) AS invalid_s2q13_2,

    SUM(CASE WHEN TRIM(S2Q16_2) IS NOT NULL
        AND NOT REGEXP_LIKE(TRIM(S2Q16_2), '^[0-9]+([.][0-9]+)?$')
        THEN 1 ELSE 0 END) AS invalid_s2q16_2,

    SUM(CASE WHEN TRIM(S2Q19_2) IS NOT NULL
        AND NOT REGEXP_LIKE(TRIM(S2Q19_2), '^[0-9]+([.][0-9]+)?$')
        THEN 1 ELSE 0 END) AS invalid_s2q19_2,

    SUM(CASE WHEN TRIM(S2Q19_3) IS NOT NULL
        AND NOT REGEXP_LIKE(TRIM(S2Q19_3), '^[0-9]+([.][0-9]+)?$')
        THEN 1 ELSE 0 END) AS invalid_s2q19_3,

    SUM(CASE WHEN TRIM(S2Q20_1) IS NOT NULL
        AND NOT REGEXP_LIKE(TRIM(S2Q20_1), '^[0-9]+([.][0-9]+)?$')
        THEN 1 ELSE 0 END) AS invalid_s2q20_1,

    SUM(CASE WHEN TRIM(S2Q20_2) IS NOT NULL
        AND NOT REGEXP_LIKE(TRIM(S2Q20_2), '^[0-9]+([.][0-9]+)?$')
        THEN 1 ELSE 0 END) AS invalid_s2q20_2

FROM STG_CROP_RAW;


SELECT column_name
FROM user_tab_columns
WHERE table_name = 'STG_CROP_RAW'
  AND (
      column_name LIKE '%DATE%'
      OR column_name LIKE '%YEAR%'
      OR column_name LIKE '%PERIOD%'
  )
ORDER BY column_id;

SELECT
    SUM(CASE WHEN TO_NUMBER(S2Q13_2) < 0 THEN 1 ELSE 0 END) AS negative_1,
    SUM(CASE WHEN TO_NUMBER(S2Q16_2) < 0 THEN 1 ELSE 0 END) AS negative_2,
    SUM(CASE WHEN TO_NUMBER(S2Q19_2) < 0 THEN 1 ELSE 0 END) AS negative_3,
    SUM(CASE WHEN TO_NUMBER(S2Q19_3) < 0 THEN 1 ELSE 0 END) AS negative_4,
    SUM(CASE WHEN TO_NUMBER(S2Q20_1) < 0 THEN 1 ELSE 0 END) AS negative_5,
    SUM(CASE WHEN TO_NUMBER(S2Q20_2) < 0 THEN 1 ELSE 0 END) AS negative_6
FROM STG_CROP_RAW;

SELECT
    S5Q12,
    COUNT(*) AS records
FROM STG_CROP_RAW
GROUP BY S5Q12
ORDER BY S5Q12;

TO_DATE(S5Q12, 'DD/MM/YYYY')

SELECT
    COUNT(*) AS total_records,
    COUNT(S5Q12) AS records_with_date,
    COUNT(*) - COUNT(S5Q12) AS missing_dates,
    SUM(
        CASE
            WHEN S5Q12 IS NOT NULL
             AND NOT REGEXP_LIKE(
                 S5Q12,
                 '^[0-3][0-9]/[0-1][0-9]/2024$'
             )
            THEN 1
            ELSE 0
        END
    ) AS incorrectly_formatted_dates
FROM STG_CROP_RAW;

SELECT S5Q12
FROM STG_CROP_RAW
WHERE S5Q12 IS NOT NULL
  AND VALIDATE_CONVERSION(
        S5Q12 AS DATE,
        'DD/MM/YYYY'
      ) = 0;