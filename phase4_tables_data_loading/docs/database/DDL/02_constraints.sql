SELECT
    SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME,
    USER AS CURRENT_USER
FROM DUAL;

SELECT
    constraint_name,
    table_name,
    constraint_type,
    status,
    validated
FROM user_constraints
ORDER BY table_name, constraint_type, constraint_name;

SELECT
    table_name,
    constraint_name,
    search_condition
FROM user_constraints
WHERE constraint_type = 'C'
  AND constraint_name LIKE 'SYS_%'
ORDER BY table_name, constraint_name;



-- 1. UNIQUE CONSTRAINTS


ALTER TABLE DISTRICT
ADD CONSTRAINT uq_district_prov_name
UNIQUE (province_id, district_name);

ALTER TABLE FARMER
ADD CONSTRAINT uq_farmer_segment_no
UNIQUE (segment_id, farmer_no);

ALTER TABLE PLOT
ADD CONSTRAINT uq_plot_farmer_no
UNIQUE (farmer_id, plot_no);

ALTER TABLE FARMER_CROP_REASON
ADD CONSTRAINT uq_fcr_farmer_order
UNIQUE (farmer_crop_id, reason_order);


-- 2. CHECK CONSTRAINTS

ALTER TABLE PLOT
ADD CONSTRAINT ck_plot_survey_weight
CHECK (survey_weight > 0);



-- 3. FOREIGN KEY CONSTRAINTS


-- Geographic relationships

ALTER TABLE DISTRICT
ADD CONSTRAINT fk_district_province
FOREIGN KEY (province_id)
REFERENCES PROVINCE (province_id);

ALTER TABLE SEGMENT
ADD CONSTRAINT fk_segment_district
FOREIGN KEY (district_id)
REFERENCES DISTRICT (district_id);

ALTER TABLE SEGMENT
ADD CONSTRAINT fk_segment_stratum
FOREIGN KEY (stratum_id)
REFERENCES STRATUM (stratum_id);


-- Farmer relationships

ALTER TABLE FARMER
ADD CONSTRAINT fk_farmer_segment
FOREIGN KEY (segment_id)
REFERENCES SEGMENT (segment_id);

ALTER TABLE FARMER
ADD CONSTRAINT fk_farmer_type
FOREIGN KEY (farmer_type_id)
REFERENCES FARMER_TYPE (farmer_type_id);

ALTER TABLE FARMER
ADD CONSTRAINT fk_farmer_relationship
FOREIGN KEY (relationship_id)
REFERENCES RELATIONSHIP_TYPE (relationship_id)
ON DELETE SET NULL;

ALTER TABLE FARMER_INTERVIEW
ADD CONSTRAINT fk_interview_farmer
FOREIGN KEY (farmer_id)
REFERENCES FARMER (farmer_id)
ON DELETE CASCADE;


-- Plot relationships

ALTER TABLE PLOT
ADD CONSTRAINT fk_plot_farmer
FOREIGN KEY (farmer_id)
REFERENCES FARMER (farmer_id);

ALTER TABLE PLOT
ADD CONSTRAINT fk_plot_erosion
FOREIGN KEY (erosion_level_id)
REFERENCES EROSION_LEVEL (erosion_level_id)
ON DELETE SET NULL;

ALTER TABLE PLOT_PRACTICE
ADD CONSTRAINT fk_plotpractice_plot
FOREIGN KEY (plot_id)
REFERENCES PLOT (plot_id)
ON DELETE CASCADE;

ALTER TABLE PLOT_PRACTICE
ADD CONSTRAINT fk_plotpractice_practice
FOREIGN KEY (practice_id)
REFERENCES PRACTICE (practice_id);


-- Crop relationships

ALTER TABLE CROP
ADD CONSTRAINT fk_crop_category
FOREIGN KEY (category_id)
REFERENCES CROP_CATEGORY (category_id);

ALTER TABLE FARMER_CROP
ADD CONSTRAINT fk_fc_farmer
FOREIGN KEY (farmer_id)
REFERENCES FARMER (farmer_id);

ALTER TABLE FARMER_CROP
ADD CONSTRAINT fk_fc_crop
FOREIGN KEY (crop_id)
REFERENCES CROP (crop_id);

ALTER TABLE FARMER_CROP
ADD CONSTRAINT fk_fc_trend
FOREIGN KEY (trend_id)
REFERENCES PRODUCTION_TREND (trend_id)
ON DELETE SET NULL;

ALTER TABLE FARMER_CROP
ADD CONSTRAINT fk_fc_market
FOREIGN KEY (market_type_id)
REFERENCES MARKET_TYPE (market_type_id)
ON DELETE SET NULL;

ALTER TABLE FARMER_CROP
ADD CONSTRAINT fk_fc_storage
FOREIGN KEY (storage_facility_id)
REFERENCES STORAGE_FACILITY (storage_facility_id)
ON DELETE SET NULL;


-- Farmer crop dependent relationships

ALTER TABLE FARMER_CROP_REASON
ADD CONSTRAINT fk_fcr_farmer_crop
FOREIGN KEY (farmer_crop_id)
REFERENCES FARMER_CROP (farmer_crop_id)
ON DELETE CASCADE;

ALTER TABLE FARMER_CROP_REASON
ADD CONSTRAINT fk_fcr_reason
FOREIGN KEY (reason_id)
REFERENCES CHANGE_REASON (reason_id);

ALTER TABLE CROP_UTILISATION
ADD CONSTRAINT fk_util_farmer_crop
FOREIGN KEY (farmer_crop_id)
REFERENCES FARMER_CROP (farmer_crop_id)
ON DELETE CASCADE;

ALTER TABLE CROP_UTILISATION
ADD CONSTRAINT fk_util_use_type
FOREIGN KEY (use_type_id)
REFERENCES USE_TYPE (use_type_id);

ALTER TABLE CROP_LOSS
ADD CONSTRAINT fk_loss_farmer_crop
FOREIGN KEY (farmer_crop_id)
REFERENCES FARMER_CROP (farmer_crop_id)
ON DELETE CASCADE;

ALTER TABLE CROP_LOSS
ADD CONSTRAINT fk_loss_stage
FOREIGN KEY (loss_stage_id)
REFERENCES LOSS_STAGE (loss_stage_id);


-- Plot crop relationships

ALTER TABLE PLOT_CROP
ADD CONSTRAINT fk_pc_plot
FOREIGN KEY (plot_id)
REFERENCES PLOT (plot_id);

ALTER TABLE PLOT_CROP
ADD CONSTRAINT fk_pc_farmer_crop
FOREIGN KEY (farmer_crop_id)
REFERENCES FARMER_CROP (farmer_crop_id);

ALTER TABLE PLOT_CROP
ADD CONSTRAINT fk_pc_sow_period
FOREIGN KEY (sowing_period_id)
REFERENCES PERIOD_WINDOW (period_id)
ON DELETE SET NULL;

ALTER TABLE PLOT_CROP
ADD CONSTRAINT fk_pc_harvest_period
FOREIGN KEY (harvest_period_id)
REFERENCES PERIOD_WINDOW (period_id)
ON DELETE SET NULL;

ALTER TABLE PLOT_CROP
ADD CONSTRAINT fk_pc_harvest_unit
FOREIGN KEY (harvest_unit_id)
REFERENCES MEASURE_UNIT (unit_id)
ON DELETE SET NULL;


-- Plot crop seed relationships

ALTER TABLE PLOT_CROP_SEED
ADD CONSTRAINT fk_pcs_plot_crop
FOREIGN KEY (plot_crop_id)
REFERENCES PLOT_CROP (plot_crop_id)
ON DELETE CASCADE;

ALTER TABLE PLOT_CROP_SEED
ADD CONSTRAINT fk_pcs_seed_type
FOREIGN KEY (seed_type_id)
REFERENCES SEED_TYPE (seed_type_id);

ALTER TABLE PLOT_CROP_SEED
ADD CONSTRAINT fk_pcs_seed_source
FOREIGN KEY (seed_source_id)
REFERENCES SEED_SOURCE (seed_source_id)
ON DELETE SET NULL;

ALTER TABLE PLOT_CROP_SEED
ADD CONSTRAINT fk_pcs_unit
FOREIGN KEY (unit_id)
REFERENCES MEASURE_UNIT (unit_id)
ON DELETE SET NULL;


-- ============================================================
-- 4. IR-7: SAME-FARMER VALIDATION
-- A PLOT_CROP row must link a plot and farmer crop belonging
-- to the same farmer.
-- ============================================================

CREATE OR REPLACE TRIGGER trg_pc_same_farmer
BEFORE INSERT OR UPDATE OF plot_id, farmer_crop_id
ON PLOT_CROP
FOR EACH ROW
DECLARE
    v_plot_farmer_id NUMBER(10);
    v_crop_farmer_id NUMBER(10);
BEGIN
    SELECT farmer_id
    INTO v_plot_farmer_id
    FROM PLOT
    WHERE plot_id = :NEW.plot_id;

    SELECT farmer_id
    INTO v_crop_farmer_id
    FROM FARMER_CROP
    WHERE farmer_crop_id = :NEW.farmer_crop_id;

    IF v_plot_farmer_id <> v_crop_farmer_id THEN
        RAISE_APPLICATION_ERROR(
            -20007,
            'IR-7 violation: plot and farmer crop must belong to the same farmer.'
        );
    END IF;
END;
/


