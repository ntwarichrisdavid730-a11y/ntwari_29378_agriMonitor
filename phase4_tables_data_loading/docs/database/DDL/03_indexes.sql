-- 1. SEGMENT

CREATE INDEX idx_seg_district
ON SEGMENT (district_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_seg_stratum
ON SEGMENT (stratum_id)
TABLESPACE AGRIMON_IDX;


-- 2. FARMER

CREATE INDEX idx_farmer_type
ON FARMER (farmer_type_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_farmer_relation
ON FARMER (relationship_id)
TABLESPACE AGRIMON_IDX;


-- 3. PLOT

CREATE INDEX idx_plot_erosion
ON PLOT (erosion_level_id)
TABLESPACE AGRIMON_IDX;


-- 4. PLOT_PRACTICE

CREATE INDEX idx_pp_practice
ON PLOT_PRACTICE (practice_id)
TABLESPACE AGRIMON_IDX;


-- 5. CROP

CREATE INDEX idx_crop_category
ON CROP (category_id)
TABLESPACE AGRIMON_IDX;


-- 6. FARMER_CROP

CREATE INDEX idx_fc_farmer
ON FARMER_CROP (farmer_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_fc_crop
ON FARMER_CROP (crop_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_fc_trend
ON FARMER_CROP (trend_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_fc_market
ON FARMER_CROP (market_type_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_fc_storage
ON FARMER_CROP (storage_facility_id)
TABLESPACE AGRIMON_IDX;


-- 7. FARMER_CROP_REASON

CREATE INDEX idx_fcr_reason
ON FARMER_CROP_REASON (reason_id)
TABLESPACE AGRIMON_IDX;


-- 8. CROP_UTILISATION

CREATE INDEX idx_util_use_type
ON CROP_UTILISATION (use_type_id)
TABLESPACE AGRIMON_IDX;


-- 9. CROP_LOSS

CREATE INDEX idx_loss_stage
ON CROP_LOSS (loss_stage_id)
TABLESPACE AGRIMON_IDX;


-- 10. PLOT_CROP

CREATE INDEX idx_pc_plot
ON PLOT_CROP (plot_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_pc_farmer_crop
ON PLOT_CROP (farmer_crop_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_pc_sowing_period
ON PLOT_CROP (sowing_period_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_pc_harvest_period
ON PLOT_CROP (harvest_period_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_pc_harvest_unit
ON PLOT_CROP (harvest_unit_id)
TABLESPACE AGRIMON_IDX;


-- 11. PLOT_CROP_SEED

CREATE INDEX idx_pcs_seed_type
ON PLOT_CROP_SEED (seed_type_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_pcs_seed_source
ON PLOT_CROP_SEED (seed_source_id)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_pcs_unit
ON PLOT_CROP_SEED (unit_id)
TABLESPACE AGRIMON_IDX;


-- 12. FREQUENTLY SEARCHED COLUMNS

CREATE INDEX idx_province_name
ON PROVINCE (province_name)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_district_name
ON DISTRICT (district_name)
TABLESPACE AGRIMON_IDX;

CREATE INDEX idx_crop_name
ON CROP (crop_name)
TABLESPACE AGRIMON_IDX;

--verifying indexes
SELECT
    index_name,
    table_name,
    tablespace_name,
    status
FROM user_indexes
WHERE index_name LIKE 'IDX_%'
ORDER BY table_name, index_name;


