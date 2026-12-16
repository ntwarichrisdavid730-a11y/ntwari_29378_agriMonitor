-- VIEW 1: FARMER CROP PRODUCTION REPORT
-- Joins farmer, crop and location information.

CREATE OR REPLACE VIEW vw_crop_production_report AS
SELECT
    f.farmer_id,
    f.farmer_no,
    c.crop_id,
    c.crop_name,
    d.district_name,
    p.province_name,
    fc.total_harvest_kg,
    fc.reported_total_loss_kg,
    fc.selling_price_per_kg
FROM FARMER_CROP fc
JOIN FARMER f
    ON fc.farmer_id = f.farmer_id
JOIN CROP c
    ON fc.crop_id = c.crop_id
JOIN SEGMENT s
    ON f.segment_id = s.segment_id
JOIN DISTRICT d
    ON s.district_id = d.district_id
JOIN PROVINCE p
    ON d.province_id = p.province_id;


-- VIEW 2: CROP PRODUCTION SUMMARY
-- Aggregates harvest and reported losses by crop.

CREATE OR REPLACE VIEW vw_crop_production_summary AS
SELECT
    c.crop_id,
    c.crop_name,
    COUNT(fc.farmer_crop_id) AS farmer_crop_records,
    SUM(fc.total_harvest_kg) AS total_harvest_kg,
    SUM(fc.reported_total_loss_kg) AS total_reported_loss_kg,
    AVG(fc.total_harvest_kg) AS average_harvest_kg
FROM CROP c
LEFT JOIN FARMER_CROP fc
    ON c.crop_id = fc.crop_id
GROUP BY
    c.crop_id,
    c.crop_name;


-- VIEW 3: PROTECTED FARMER CROP REPORT
-- WITH READ ONLY prevents DML through this view.

CREATE OR REPLACE VIEW vw_farmer_crop_readonly AS
SELECT
    fc.farmer_crop_id,
    fc.farmer_id,
    f.farmer_no,
    fc.crop_id,
    c.crop_name,
    fc.total_harvest_kg,
    fc.reported_total_loss_kg
FROM FARMER_CROP fc
JOIN FARMER f
    ON fc.farmer_id = f.farmer_id
JOIN CROP c
    ON fc.crop_id = c.crop_id
WITH READ ONLY;

--verification
SELECT
    view_name,
    text_length
FROM user_views
WHERE view_name IN (
    'VW_CROP_PRODUCTION_REPORT',
    'VW_CROP_PRODUCTION_SUMMARY',
    'VW_FARMER_CROP_READONLY'
)
ORDER BY view_name;



