# AgriMonitor Rwanda — Logical Data Dictionary (3NF)

**Project:** Rwanda Crop Production, Utilisation and Post-Harvest Loss Monitoring System  
**Short Name:** AgriMonitor Rwanda  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Academic Year:** 2026–2027, Semester I  
**Author:** NTWARI Chris David  
**Student ID:** 29378  
**Scope:** Logical data dictionary for the proposed 30-table Third Normal Form (3NF) schema. Oracle-specific data types and column sizes will be defined during Phase IV.

---

## 1. Geography and Survey Frame Tables

### 1.1 PROVINCE

Stores Rwanda's top-level administrative regions represented in the agricultural survey.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `province_id` | PK | Surrogate identifier for a province | Yes | Yes |
| `province_name` | | Name of the province | Yes | Yes |

### 1.2 DISTRICT

Stores districts belonging to provinces.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `district_id` | PK | Surrogate identifier for a district | Yes | Yes |
| `province_id` | FK | References `PROVINCE.province_id` | Yes | No |
| `district_name` | | Name of the district | Yes | No |

**Candidate business rule:** The combination of `province_id` and `district_name` should be unique.

### 1.3 STRATUM

Stores survey sampling stratum classifications.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `stratum_id` | PK | Surrogate identifier for a survey stratum | Yes | Yes |
| `stratum_name` | | Descriptive label of the sampling stratum | Yes | Yes |

### 1.4 SEGMENT

Stores NISR sampling segments or Large-Scale Farmer (LSF) frame units.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `segment_id` | PK | Survey segment identifier (`Segment_ID` / `IDQUEST`) | Yes | Yes |
| `district_id` | FK | References `DISTRICT.district_id` | Yes | No |
| `stratum_id` | FK | References `STRATUM.stratum_id` | Yes | No |
| `segment_no` | | Segment or LSF number within the sampling frame (`s1q4`) | Yes | No |

---

## 2. Farmer and Interview Tables

### 2.1 FARMER_TYPE

Stores classifications of farmers or Large-Scale Farmer (LSF) operating structures.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `farmer_type_id` | PK | Surrogate identifier for a farmer or LSF type | Yes | Yes |
| `type_name` | | Description of the farmer or LSF type (`s1q7`) | Yes | Yes |

### 2.2 RELATIONSHIP_TYPE

Stores the relationship of a respondent to the farmer when the farmer did not respond directly.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `relationship_id` | PK | Surrogate identifier for a respondent relationship | Yes | Yes |
| `relationship_name` | | Relationship description (`s1q17`) | Yes | Yes |

### 2.3 FARMER

Stores surveyed farmers or farming entities within survey segments.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `farmer_id` | PK | Surrogate identifier for a farmer record | Yes | Yes |
| `segment_id` | FK | References `SEGMENT.segment_id` | Yes | No |
| `farmer_type_id` | FK | References `FARMER_TYPE.farmer_type_id` | Yes | No |
| `relationship_id` | FK | References `RELATIONSHIP_TYPE.relationship_id`; null when not applicable | No | No |
| `farmer_no` | | Farmer or LSF number within the segment (`s1q6`) | Yes | No |
| `gender` | | Gender recorded for the farmer (`s1q8`) | No | No |
| `age` | | Age of the farmer in years (`s1q9`) | No | No |
| `responded_himself` | | Indicates whether the farmer answered personally (`s1q14`) | No | No |
| `relationship_other` | | Free-text relationship description when "Other" is selected (`s1q17_o`) | No | No |

**Candidate business rule:** The combination of `segment_id` and `farmer_no` should uniquely identify a farmer within a segment. This rule must be validated against the source records before implementation.

**Data-quality note:** Age and other farmer-level attributes must be checked for conflicting values across records. Any conflict-resolution approach must be documented before loading the final data.

### 2.4 FARMER_INTERVIEW

Stores distinct interview dates recorded for a farmer (`s5q12`). This table allows a farmer to have multiple interview dates without storing repeated interview-date values in the FARMER table.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `farmer_id` | PK, FK | References `FARMER.farmer_id` | Yes | Part of PK |
| `interview_date` | PK | Date on which the interview was conducted (`s5q12`) | Yes | Part of PK |

**Primary key:** (`farmer_id`, `interview_date`).

**Data-quality note:** Missing interview dates must be handled during data preparation. The final number of interview records will be calculated from distinct valid farmer-date combinations.

---

## 3. Plot and Land-Practice Tables

### 3.1 EROSION_LEVEL

Stores the degree of soil erosion reported for an agricultural plot.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `erosion_level_id` | PK | Surrogate identifier for an erosion level | Yes | Yes |
| `level_name` | | Soil erosion severity label (`s4q1`) | Yes | Yes |

### 3.2 PLOT

Stores surveyed agricultural plots belonging to farmers.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `plot_id` | PK | Surrogate identifier for a surveyed plot | Yes | Yes |
| `farmer_id` | FK | References `FARMER.farmer_id` | Yes | No |
| `erosion_level_id` | FK | References `EROSION_LEVEL.erosion_level_id` | No | No |
| `plot_no` | | Plot number for the farmer (`s2q1`) | Yes | No |
| `area_sqm` | | Measured plot area in square metres (`s2q2`) | Yes | No |
| `survey_weight` | | Survey sampling weight assigned to the plot (`plot_weight`) | Yes | No |

**Candidate business rule:** The combination of `farmer_id` and `plot_no` should be unique if plot numbers are unique within each farmer's records. Validate this against the source before enforcing it.

### 3.3 PRACTICE

Stores the controlled list of agricultural, soil-conservation, irrigation and equipment practices recorded in the survey.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `practice_id` | PK | Surrogate identifier for an agricultural practice | Yes | Yes |
| `practice_name` | | Name of the agricultural practice represented by plot-level survey items | Yes | Yes |

### 3.4 PLOT_PRACTICE

Associates agricultural practices with plots and records whether each practice was applied.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `plot_id` | PK, FK | References `PLOT.plot_id` | Yes | Part of PK |
| `practice_id` | PK, FK | References `PRACTICE.practice_id` | Yes | Part of PK |
| `is_used` | | Indicates whether the practice was used on the plot | Yes | No |

**Primary key:** (`plot_id`, `practice_id`).

This table resolves the many-to-many relationship between PLOT and PRACTICE.

---

## 4. Crop, Farmer-Crop and Post-Harvest Tables

### 4.1 CROP_CATEGORY

Stores high-level groupings of surveyed crops.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `category_id` | PK | Surrogate identifier for a crop category | Yes | Yes |
| `category_name` | | Name of the crop category (`CropCategory`) | Yes | Yes |

### 4.2 CROP

Stores the crop catalogue and its associated category.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `crop_id` | PK | Surrogate identifier for a crop | Yes | Yes |
| `category_id` | FK | References `CROP_CATEGORY.category_id` | Yes | No |
| `crop_name` | | Standardised crop name (`s2q4`) | Yes | No |

**Candidate business rule:** Validate whether crop names are unique globally or only within a crop category before selecting the appropriate uniqueness constraint.

### 4.3 PRODUCTION_TREND

Stores classifications describing changes in current-season production compared with the same season in the previous year.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `trend_id` | PK | Surrogate identifier for a production trend | Yes | Yes |
| `trend_name` | | Description of production change (`s2q23`) | Yes | Yes |

### 4.4 MARKET_TYPE

Stores categories of markets or buyers to which harvested crops were sold.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `market_type_id` | PK | Surrogate identifier for a market type | Yes | Yes |
| `market_name` | | Name or category of the market (`s2q27`) | Yes | Yes |

### 4.5 STORAGE_FACILITY

Stores types of storage facilities used for harvested crops.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `storage_facility_id` | PK | Surrogate identifier for a storage facility | Yes | Yes |
| `facility_name` | | Name or type of storage facility (`s2q37`) | Yes | Yes |

### 4.6 FARMER_CROP

Stores farmer-level crop production summaries, including harvest totals, selling price, storage quantities and reported total losses.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `farmer_crop_id` | PK | Surrogate identifier for a farmer-crop summary | Yes | Yes |
| `farmer_id` | FK | References `FARMER.farmer_id` | Yes | No |
| `crop_id` | FK | References `CROP.crop_id` | Yes | No |
| `trend_id` | FK | References `PRODUCTION_TREND.trend_id` | No | No |
| `market_type_id` | FK | References `MARKET_TYPE.market_type_id` | No | No |
| `storage_facility_id` | FK | References `STORAGE_FACILITY.storage_facility_id` | No | No |
| `total_harvest_kg` | | Total crop harvest across the farmer's plots in kilograms (`s2q22`) | No | No |
| `selling_price_per_kg` | | Selling price per kilogram in RWF (`s2q28`) | No | No |
| `qty_public_storage_kg` | | Quantity stored in public storage in kilograms (`s2q38`) | No | No |
| `reported_total_loss_kg` | | Total reported post-harvest crop loss in kilograms (`s2q39`) | No | No |

**Design note:** The proposed single foreign keys for market type and storage facility assume one applicable value per farmer-crop summary. If the source records permit multiple markets or storage facilities for one farmer-crop, these relationships must instead be represented using separate associative tables.

**Data-quality note:** The relationship between total harvest, utilisation quantities and reported losses must be validated. Do not assume that all quantities add up without checking their source definitions.

### 4.7 USE_TYPE

Stores the controlled list of harvest utilisation channels.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `use_type_id` | PK | Surrogate identifier for a utilisation category | Yes | Yes |
| `use_name` | | Name of a utilisation channel (`s2q25_1`–`s2q36`, `s2q40`) | Yes | Yes |

### 4.8 CROP_UTILISATION

Records quantities allocated to different utilisation channels for each farmer-crop summary.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `farmer_crop_id` | PK, FK | References `FARMER_CROP.farmer_crop_id` | Yes | Part of PK |
| `use_type_id` | PK, FK | References `USE_TYPE.use_type_id` | Yes | Part of PK |
| `qty_kg` | | Quantity allocated to the utilisation channel in kilograms | Yes | No |

**Primary key:** (`farmer_crop_id`, `use_type_id`).

### 4.9 LOSS_STAGE

Stores controlled classifications of post-harvest and farm-level loss stages or causes.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `loss_stage_id` | PK | Surrogate identifier for a loss stage | Yes | Yes |
| `stage_name` | | Name of a loss stage or cause (`s2q41`–`s2q50`) | Yes | Yes |

### 4.10 CROP_LOSS

Records crop loss quantities by stage for each farmer-crop summary.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `farmer_crop_id` | PK, FK | References `FARMER_CROP.farmer_crop_id` | Yes | Part of PK |
| `loss_stage_id` | PK, FK | References `LOSS_STAGE.loss_stage_id` | Yes | Part of PK |
| `qty_kg` | | Quantity lost at the specified stage or cause in kilograms | Yes | No |

**Primary key:** (`farmer_crop_id`, `loss_stage_id`).

### 4.11 CHANGE_REASON

Stores controlled descriptions of reasons for changes in crop production compared with the previous season.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `reason_id` | PK | Surrogate identifier for a production-change reason | Yes | Yes |
| `reason_text` | | Description of the reason (`s2q24_a`, `s2q24_b`, `s2q24_c`) | Yes | Yes |

### 4.12 FARMER_CROP_REASON

Associates farmer-crop summaries with their reported production-change explanations and preserves their original sequence.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `farmer_crop_id` | PK, FK | References `FARMER_CROP.farmer_crop_id` | Yes | Part of PK |
| `reason_id` | PK, FK | References `CHANGE_REASON.reason_id` | Yes | Part of PK |
| `reason_order` | | Sequence or priority of the explanation (1, 2 or 3) | Yes | No |

**Primary key:** (`farmer_crop_id`, `reason_id`).

**Additional uniqueness rule:** (`farmer_crop_id`, `reason_order`) should be unique to prevent two reasons from occupying the same sequence position for one farmer-crop summary.

---

## 5. Plot-Crop and Seed Tables

### 5.1 MEASURE_UNIT

Stores controlled physical measurement units used for seed and harvest quantities.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `unit_id` | PK | Surrogate identifier for a measurement unit | Yes | Yes |
| `unit_name` | | Measurement unit label (`s2q13_1`, `s2q16_1`, `s2q19_1`) | Yes | Yes |

### 5.2 PERIOD_WINDOW

Stores calendar-period labels used to record sowing and expected harvesting windows.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `period_id` | PK | Surrogate identifier for a calendar time window | Yes | Yes |
| `period_label` | | Text label of the sowing or harvest period (`s2q7`, `s2q8`) | Yes | Yes |

### 5.3 PLOT_CROP

Represents a specific crop cultivated on a specific plot during the survey season. Each record corresponds to a raw survey observation identified by `id`.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `plot_crop_id` | PK | Original plot-crop observation identifier (`id`) | Yes | Yes |
| `plot_id` | FK | References `PLOT.plot_id` | Yes | No |
| `farmer_crop_id` | FK | References `FARMER_CROP.farmer_crop_id` | Yes | No |
| `sowing_period_id` | FK | References `PERIOD_WINDOW.period_id` for sowing period (`s2q7`) | No | No |
| `harvest_period_id` | FK | References `PERIOD_WINDOW.period_id` for expected harvest period (`s2q8`) | No | No |
| `harvest_unit_id` | FK | References `MEASURE_UNIT.unit_id` for harvested quantity unit (`s2q19_1`) | No | No |
| `crop_other_name` | | Free-text crop name when the crop is reported as "Other" (`s2q4_o`) | No | No |
| `seed_current_season` | | Indicates whether seed sown was for the current season (`s2q12`) | No | No |
| `plants_total` | | Total plant count on the plot for perennial crops (`s2q5`) | No | No |
| `plants_to_harvest` | | Number of perennial plants to be harvested during the season (`s2q6`) | No | No |
| `harvested_qty_unit` | | Quantity already harvested in the reported measurement unit (`s2q19_2`) | No | No |
| `harvested_kg` | | Quantity already harvested in kilograms (`s2q19_3`) | No | No |
| `remaining_qty_unit` | | Remaining quantity to be harvested in the reported measurement unit (`s2q20_1`) | No | No |
| `remaining_kg` | | Remaining quantity to be harvested in kilograms (`s2q20_2`) | No | No |

**Integrity rule:** The farmer associated with `PLOT.plot_id` must be the same farmer associated with `FARMER_CROP.farmer_crop_id`. The implementation must enforce this cross-reference consistency using an appropriate database constraint design or validation mechanism.

### 5.4 SEED_TYPE

Stores classifications of seed varieties sown, such as traditional and improved seed.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `seed_type_id` | PK | Surrogate identifier for a seed type | Yes | Yes |
| `seed_type_name` | | Name of the seed category (`s2q11`) | Yes | Yes |

### 5.5 SEED_SOURCE

Stores supplier or origin categories for seeds.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `seed_source_id` | PK | Surrogate identifier for a seed source | Yes | Yes |
| `source_name` | | Name or category of the seed source (`s2q10`) | Yes | Yes |

### 5.6 PLOT_CROP_SEED

Records seed quantities, purchase amounts and seed sources by seed type for each plot-crop observation.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| `plot_crop_id` | PK, FK | References `PLOT_CROP.plot_crop_id` | Yes | Part of PK |
| `seed_type_id` | PK, FK | References `SEED_TYPE.seed_type_id` | Yes | Part of PK |
| `seed_source_id` | FK | References `SEED_SOURCE.seed_source_id` | No | No |
| `unit_id` | FK | References `MEASURE_UNIT.unit_id` (`s2q13_1` or `s2q16_1`) | No | No |
| `qty_sown` | | Quantity of seed sown (`s2q13_2` or `s2q16_2`) | No | No |
| `qty_purchased` | | Quantity of seed purchased and sown (`s2q14` or `s2q17`) | No | No |
| `amount_spent_rwf` | | Amount spent purchasing seed in RWF (`s2q15` or `s2q18`) | No | No |
| `seed_source_other` | | Free-text seed source when "Other" is specified (`s2q10_o`) | No | No |

**Primary key:** (`plot_crop_id`, `seed_type_id`).

**Validation requirement:** Confirm that each plot-crop observation has no more than one record per seed type in the source data before implementing this composite primary key.

---

## 6. Relationships and Integrity Rules

The logical relationships between the tables are summarised below.

| Parent table | Child table | Relationship | Description |
|---|---|---|---|
| `PROVINCE` | `DISTRICT` | One-to-many | One province can contain multiple districts. |
| `DISTRICT` | `SEGMENT` | One-to-many | One district can contain multiple survey segments. |
| `STRATUM` | `SEGMENT` | One-to-many | One stratum can classify multiple segments. |
| `SEGMENT` | `FARMER` | One-to-many | One segment can contain multiple farmers. |
| `FARMER_TYPE` | `FARMER` | One-to-many | One farmer type can classify multiple farmers. |
| `RELATIONSHIP_TYPE` | `FARMER` | One-to-many | One relationship type can apply to multiple farmer records. |
| `FARMER` | `FARMER_INTERVIEW` | One-to-many | One farmer can have multiple interview dates. |
| `FARMER` | `PLOT` | One-to-many | One farmer can own or operate multiple surveyed plots. |
| `EROSION_LEVEL` | `PLOT` | One-to-many | One erosion level can apply to multiple plots. |
| `PLOT` | `PLOT_PRACTICE` | One-to-many | One plot can have multiple practice records. |
| `PRACTICE` | `PLOT_PRACTICE` | One-to-many | One practice can be recorded for multiple plots. |
| `CROP_CATEGORY` | `CROP` | One-to-many | One category can contain multiple crops. |
| `FARMER` | `FARMER_CROP` | One-to-many | One farmer can have multiple crop summaries. |
| `CROP` | `FARMER_CROP` | One-to-many | One crop can appear in multiple farmer-crop summaries. |
| `PRODUCTION_TREND` | `FARMER_CROP` | One-to-many | One production trend can apply to multiple summaries. |
| `MARKET_TYPE` | `FARMER_CROP` | One-to-many | One market type can be associated with multiple summaries. |
| `STORAGE_FACILITY` | `FARMER_CROP` | One-to-many | One facility type can be associated with multiple summaries. |
| `FARMER_CROP` | `CROP_UTILISATION` | One-to-many | One farmer-crop summary can have multiple utilisation records. |
| `USE_TYPE` | `CROP_UTILISATION` | One-to-many | One utilisation type can appear in multiple summaries. |
| `FARMER_CROP` | `CROP_LOSS` | One-to-many | One farmer-crop summary can have multiple loss records. |
| `LOSS_STAGE` | `CROP_LOSS` | One-to-many | One loss stage can appear in multiple summaries. |
| `FARMER_CROP` | `FARMER_CROP_REASON` | One-to-many | One farmer-crop summary can have multiple reasons. |
| `CHANGE_REASON` | `FARMER_CROP_REASON` | One-to-many | One reason can apply to multiple summaries. |
| `PLOT` | `PLOT_CROP` | One-to-many | One plot can contain multiple crop observations. |
| `FARMER_CROP` | `PLOT_CROP` | One-to-many | One farmer-crop summary can relate to multiple plot-crop observations. |
| `PERIOD_WINDOW` | `PLOT_CROP` | One-to-many | One period label can be used by multiple plot-crop records. |
| `MEASURE_UNIT` | `PLOT_CROP` | One-to-many | One measurement unit can be used by multiple plot-crop records. |
| `PLOT_CROP` | `PLOT_CROP_SEED` | One-to-many | One plot-crop observation can have multiple seed records. |
| `SEED_TYPE` | `PLOT_CROP_SEED` | One-to-many | One seed type can appear in multiple plot-crop seed records. |
| `SEED_SOURCE` | `PLOT_CROP_SEED` | One-to-many | One seed source can appear in multiple plot-crop seed records. |
| `MEASURE_UNIT` | `PLOT_CROP_SEED` | One-to-many | One measurement unit can be used in multiple seed records. |

### Additional integrity rules to validate

The following rules should be checked against the actual dataset before being enforced as database constraints:

1. `FARMER`: (`segment_id`, `farmer_no`) should uniquely identify a farmer within a segment.
2. `PLOT`: (`farmer_id`, `plot_no`) should uniquely identify a plot within a farmer.
3. `DISTRICT`: (`province_id`, `district_name`) should uniquely identify a district within a province.
4. `FARMER_CROP`: Check whether (`farmer_id`, `crop_id`) uniquely identifies a farmer-crop summary before enforcing this combination as unique.
5. `FARMER_CROP_REASON`: (`farmer_crop_id`, `reason_order`) should be unique.
6. `PLOT_CROP_SEED`: Confirm that (`plot_crop_id`, `seed_type_id`) uniquely identifies seed records.
7. `PLOT_CROP`: Ensure that the farmer linked through the plot is consistent with the farmer linked through the farmer-crop summary.

---

## 7. Data Quality and Implementation Notes

The logical schema is based on the NISR Season B Crop Production dataset. The original dataset contains 35,584 observations and 98 columns. The proposed schema reorganises the survey information into related entities to reduce duplication and improve data integrity.

The following issues must be addressed during data preparation and implementation:

- Missing values must be reviewed according to the meaning of each survey question. A missing response must not automatically be converted to zero.
- Negative loss values must be investigated before deciding whether they are invalid or require a documented correction.
- Crop names with trailing spaces must be standardised during the cleaning stage.
- Total reported losses and cause-specific losses must be compared without assuming that their values always sum to the same amount.
- Harvest and utilisation quantities must be interpreted using their original survey definitions and measurement units.
- Farmer-level fields with conflicting values must have a documented conflict-resolution method.
- Interview dates must be preserved as distinct farmer-date records where multiple dates are reported.
- Free-text "Other" responses must be retained where they contain meaningful information.

The original raw CSV must remain unchanged. Cleaning and transformation will be performed on a separate working copy during Phase IV.

---

## 8. Oracle Implementation Scope

This document describes the logical database design. Oracle-specific data types, field sizes, check constraints, indexes and implementation details will be defined during Phase IV.

The implementation will include:

- Primary key constraints for all tables.
- Foreign key constraints to enforce relationships.
- Unique constraints for validated business rules.
- Appropriate nullability rules.
- Check constraints for valid flags and quantities where justified by the source definitions.
- Data validation and reconciliation procedures during loading.

The final Oracle schema must be tested against the original survey data to confirm that the logical relationships preserve the source information correctly.

