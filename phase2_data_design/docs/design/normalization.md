# AgriMonitor Rwanda — Phase II: Normalization (UNF → 1NF → 2NF → 3NF)

**Dataset:** NISR Seasonal Agricultural Survey 2024, Season B – production file (`data/raw/sas_2024_seasonB_production.csv`, 35,584 rows × 98 columns).
**Worked example used throughout:** farmer **Segment_ID 52008, farmer no. 1** (a large-scale farmer in Nyagatare, East) — 23 raw rows, 15 plots, 3 crops (Avocado, Bush bean, Maize). All sample rows below are copied from the real file.

> Surrogate ids (`farmer_id`, `plot_id`, …) shown in the 3NF tables are illustrative; the final values are assigned when the data is loaded in Phase IV.

---

## 0. What one raw row is, and what the data tells us about its keys

One raw row (`id`) = **one crop grown on one plot of one farmer** in Season B 2024. I tested every candidate dependency on all 35,584 rows (null values ignored); a "violation" is a determinant value that maps to more than one dependent value:


| Determinant (what identifies it) | Determines these raw columns | Violations found |
|---|---|---|
| Segment_ID | s1q1, s1q2, s1q3, s1q4 | 0 |
| s1q2 (district) | s1q1 (province) | 0 |
| Segment_ID + s1q6 (farmer) | s1q7 (farmer type) | 0 |
| Segment_ID + s1q6 + s2q1 (plot) | s2q2, s4q1, plot_weight, s3q3, s3q9, s3q17, s3q19, s4q3, s4q4, s4q6, s4q9, s4q10_1, s4q11_1, s4q12_1, s4q15 | 0 |
| Segment_ID + s1q6 + s2q4 (farmer-crop) | s2q22 ... s2q50 (totals, uses, losses, market, storage), excluding reasons | 0 |
| s2q4 (crop) | CropCategory | 0 |
| Segment_ID + s1q6 + s2q1 + s2q4 | all 35,584 rows unique? | 0 |


Reading the evidence:

* `Segment_ID` alone fixes province, district, stratum and segment number → these belong to a **segment**, not to a crop row.
* The natural key of a raw row is **(Segment_ID, s1q6, s2q1, s2q4)** = (segment, farmer, plot, crop); it has 0 duplicates.
* **Key discovery:** the crop totals `s2q22` to `s2q50` (total harvest, how production was used, losses, market, storage) have **0 violations when grouped by (farmer, crop)**: they are repeated unchanged on every plot where the farmer grows that crop (2,251 raw rows are such repeats). They are therefore *partial dependencies* of the row key and must move to a **farmer-crop** table. Plot-level fields (area, erosion, practices) depend on the plot only.
* Data-entry conflicts exist inside values expected to be consistent for one farmer (e.g. 71 farmers have more than one recorded interview date, and 7 farmers have two different ages). These conflicts must be investigated during Phase IV. The design does not assume that one interview date can be selected for every farmer. Instead, each distinct recorded interview date is preserved in a separate FARMER_INTERVIEW table.

---

## 1. UNF — Unnormalised form (the raw wide file)

The raw file is one wide row per plot-crop. It mixes segment, farmer, plot, crop and farmer-crop facts, and it contains **repeating groups** stored as numbered or lettered columns.

**UNF-A — identification part of three real raw rows**


| id | Segment_ID | s1q1 | s1q2 | s1q6 | s1q7 | s2q1 | s2q2 | s2q4 | CropCategory | s2q22 |
|---|---|---|---|---|---|---|---|---|---|---|
| 648 | 52008 | East | Nyagatare | 1 | Large scale  farmer as Coperative/Company/Association | 1 | 14366.279 | Avocado | Fruits | 43319 |
| 649 | 52008 | East | Nyagatare | 1 | Large scale  farmer as Coperative/Company/Association | 1 | 14366.279 | Bush bean | Bush bean | 3231 |
| 653 | 52008 | East | Nyagatare | 1 | Large scale  farmer as Coperative/Company/Association | 4 | 8871.0166 | Maize | Maize | 51703 |


**UNF-B — the repeating groups in the same three rows** (a/b/c reasons, 10 loss columns, 13 use columns, 2 × 4 seed columns, 12 practice flags)


| id | s2q24_a | s2q24_b | s2q24_c | s2q26 | s2q29 | s2q32 | s2q41 | s2q42 | s2q44 | s2q49 | s2q11 | s2q13_2 | s2q16_2 | s3q3 | s3q9 | s4q15 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 648 | Drought | Insufficient rainfall | Diseases and pests | 40019 | 300 | 2700 | 0 | 4000 | 2000 | 300 | Traditional seeds |  |  | Yes | No |  |
| 649 | Heavy rainfall/Hailstones | Insufficient rainfall |  | 2331 | 140 | 150 | 0 | 0 | 0 | 0 | Traditional seeds | 142.3 |  | Yes | No |  |
| 653 | Insufficient rainfall |  |  | 50403 | 294 | 700 | 0 | 0 | 0 | 0 | Improved seeds |  | 18 | Yes | Yes |  |


Problems in UNF: (1) the same segment/farmer/plot values are repeated on every row; (2) columns such as `s2q41…s2q50` repeat one concept ten times; (3) most of the cells in these groups are empty (15 of the 98 columns are more than 90% blank); (4) adding a new loss stage or use would require a new column.

---

## 2. 1NF — remove repeating groups, one value per cell

**Dependency removed: repeating groups.** Each repeating group becomes its own relation with one row per item, so every cell holds a single value. The main relation keeps key **(Segment_ID, s1q6, s2q1, s2q4)**.

**1NF-a  Main relation (single-valued columns only)**


| id | Segment_ID | s1q6 | s2q1 | s2q4 | s2q2 | s2q22 | s2q23 | s2q27 | s2q28 |
|---|---|---|---|---|---|---|---|---|---|
| 648 | 52008 | 1 | 1 | Avocado | 14366.279 | 43319 | Was highly decreased | Cooperative/company/Association | 130 |
| 649 | 52008 | 1 | 1 | Bush bean | 14366.279 | 3231 | Was decreased | Farm/Home | 600 |
| 653 | 52008 | 1 | 4 | Maize | 8871.0166 | 51703 | Was decreased | Farm/Home | 260 |
| 669 | 52008 | 1 | 16 | Maize | 7495.9609 | 51703 | Was decreased | Farm/Home | 260 |


**1NF-b  Seeds** — the traditional/improved column groups (`s2q13_*`/`s2q16_*`) become one row per seed type. Key: (id, seed_type).


| id | Segment_ID | s1q6 | s2q1 | s2q4 | seed_type | unit | qty_sown | qty_purchased | amount_rwf | source |
|---|---|---|---|---|---|---|---|---|---|---|
| 649 | 52008 | 1 | 1 | Bush bean | Traditional | Kg | 142.3 | 0 |  |  |
| 653 | 52008 | 1 | 4 | Maize | Improved | Kg | 18 | 18 | 18000 | Agro dealers |
| 655 | 52008 | 1 | 5 | Maize | Improved | Kg | 1.2 | 1.2 | 1200 | Agro dealers |
| 659 | 52008 | 1 | 7 | Maize | Traditional | Kg | 38.4 | 38.4 | 38400 |  |


**1NF-c  Uses of production** — 13 columns (`s2q25_1 … s2q40`) become one row per use. Key: (id, use_type). Five of the seven non-zero rows of id 653:


| id | Segment_ID | s1q6 | s2q4 | use_type | qty_kg |
|---|---|---|---|---|---|
| 653 | 52008 | 1 | Maize | Transformed - food | 294 |
| 653 | 52008 | 1 | Maize | Transformed - other | 126 |
| 653 | 52008 | 1 | Maize | Sold | 50403 |
| 653 | 52008 | 1 | Maize | Household consumption | 294 |
| 653 | 52008 | 1 | Maize | Gift | 700 |


**1NF-d  Losses** — 10 loss columns (`s2q41 … s2q50`) become one row per stage. Key: (id, loss_stage). Id 648 (Avocado): three stages have a loss, two are zero.


| id | Segment_ID | s1q6 | s2q4 | loss_stage | qty_kg |
|---|---|---|---|---|---|
| 648 | 52008 | 1 | Avocado | Theft at farm | 0 |
| 648 | 52008 | 1 | Avocado | Pests/insects | 4000 |
| 648 | 52008 | 1 | Avocado | Birds/animals | 0 |
| 648 | 52008 | 1 | Avocado | Fallen stalks | 2000 |
| 648 | 52008 | 1 | Avocado | Packaging | 300 |


**1NF-e  Reasons for production change** — `s2q24_a/b/c` become one row per reason. Key: (id, reason_order).


| id | Segment_ID | s1q6 | s2q4 | reason_order | reason |
|---|---|---|---|---|---|
| 648 | 52008 | 1 | Avocado | 1 | Drought |
| 648 | 52008 | 1 | Avocado | 2 | Insufficient rainfall |
| 648 | 52008 | 1 | Avocado | 3 | Diseases and pests |
| 649 | 52008 | 1 | Bush bean | 1 | Heavy rainfall/Hailstones |
| 649 | 52008 | 1 | Bush bean | 2 | Insufficient rainfall |


**1NF-f  Practices** — 12 Yes/No columns (`s3q3 … s4q15`) become one row per practice. Key: (id, practice). First five of twelve rows for id 653:


| id | Segment_ID | s1q6 | s2q1 | practice | answer |
|---|---|---|---|---|---|
| 653 | 52008 | 1 | 4 | Organic fertilizer used | Yes |
| 653 | 52008 | 1 | 4 | Inorganic fertilizer used | Yes |
| 653 | 52008 | 1 | 4 | Micro-nutrients used |  |
| 653 | 52008 | 1 | 4 | Pesticide/fungicide used | Yes |
| 653 | 52008 | 1 | 4 | Anti-erosion activity on plot | Yes |


Also made atomic: `s2q11 = "1&2"` (70 rows, two seed types in one cell) becomes two seed rows.

---

## 3. 2NF — remove partial dependencies

**Dependency removed: partial dependencies.** In 1NF the key is composite, but many columns depend on only *part* of it. Each part becomes its own table (evidence in section 0).

**3.1 SEGMENT** — province, district, stratum and segment number depend only on `Segment_ID`, not on farmer, plot or crop.


| Segment_ID | s1q4 | s1q1 | s1q2 | s1q3 |
|---|---|---|---|---|
| 12001 | 1 | Kigali | Gasabo | Large Scale Farmer/LSF |
| 52005 | 5 | East | Nyagatare | Large Scale Farmer/LSF |
| 52008 | 8 | East | Nyagatare | Large Scale Farmer/LSF |
| 53007 | 7 | East | Gatsibo | Large Scale Farmer/LSF |


**3.2 FARMER** — farmer type, gender, age and respondent status depend on (Segment_ID, s1q6), not on plot or crop. Interview date is excluded because some farmers have more than one recorded date.


| Segment_ID | s1q6 | s1q7 | s1q8 | s1q9 | s1q14 |
|---|---|---|---|---|---|
| 12001 | 55 | Large scale farmer as individual | Male | 68 | No |
| 52005 | 1 | Large scale farmer as individual | Male | 75 | No |
| 52008 | 1 | Large scale  farmer as Coperative/Company/Association |  |  | Yes |


**3.2a FARMER_INTERVIEW** — interview dates are stored separately because one farmer may have more than one recorded date. The table preserves each distinct farmer-date combination instead of choosing one date and discarding the others.


| farmer_id | interview_date |
|---|---|
| 10451 | 2024-07-25 |
| 10451 | 2024-07-27 |


**Key:** (farmer_id, interview_date) is the composite primary key. The final number of FARMER_INTERVIEW rows must be calculated during Phase IV from the distinct (farmer, interview date) combinations in the raw file.


**3.3 PLOT** — area, erosion level, survey weight and the 12 practice answers depend only on (Segment_ID, s1q6, s2q1), not on which crop is grown.


| Segment_ID | s1q6 | s2q1 | s2q2 | s4q1 | plot_weight |
|---|---|---|---|---|---|
| 52008 | 1 | 1 | 14366.279 | Very Low (Splash erosion) | 1 |
| 52008 | 1 | 4 | 8871.0166 | Very Low (Splash erosion) | 1 |
| 52008 | 1 | 16 | 7495.9609 | Very Low (Splash erosion) | 1 |
| 52008 | 1 | 17 | 31839.357 | Very Low (Splash erosion) | 1 |


**3.4 FARMER_CROP** — total harvest, trend, market, price, storage, losses (and, re-keyed, uses and reasons) depend only on (Segment_ID, s1q6, s2q4), so the three Maize rows for plots 4, 5, 6 … share one set of values instead of repeating them.


| Segment_ID | s1q6 | s2q4 | s2q22 | s2q23 | s2q27 | s2q28 | s2q37 | s2q39 |
|---|---|---|---|---|---|---|---|---|
| 52008 | 1 | Avocado | 43319 | Was highly decreased | Cooperative/company/Association | 130 |  | 300 |
| 52008 | 1 | Bush bean | 3231 | Was decreased | Farm/Home | 600 |  | 50 |
| 52008 | 1 | Maize | 51703 | Was decreased | Farm/Home | 260 | Own storage | 40 |


**3.5 PLOT_CROP** — what remains per (plot, crop): sowing/harvest windows, perennial plant counts and the plot's own harvest quantities. The three child tables are re-keyed: seeds stay at plot-crop level; **uses, losses and reasons move to farmer-crop level** (their quantities depend only on farmer + crop).


| id | s2q1 | s2q4 | s2q7 | s2q8 | s2q19_3 | s2q20_2 |
|---|---|---|---|---|---|---|
| 648 | 1 | Avocado | Other season (applicable for all crops) | Before 01/05 | 5580 | 651 |
| 649 | 1 | Bush bean | Between 16-28/02 | Between 01- 15/06 | 987 | 0 |
| 653 | 4 | Maize | Between 16-28/02 | Between 01-15/07 | 3692 | 0 |
| 669 | 16 | Maize | Between 16-28/02 | Between 01-15/07 | 3447 | 0 |


---

## 4. 3NF — remove transitive dependencies

**Dependency removed: transitive dependencies** (a non-key column determines another non-key column). Each one becomes a lookup table referenced by a foreign key.

| Split | Transitive dependency removed (one sentence) |
|---|---|
| **PROVINCE ← DISTRICT ← SEGMENT** | Segment → district → province: the province depends on the district, not directly on the segment, so province moves to PROVINCE and the segment keeps only `district_id`. |
| **STRATUM** | Segment → stratum name: the stratum text is a description of the stratum, so it becomes a lookup referenced by `stratum_id`. |
| **CROP_CATEGORY ← CROP ← FARMER_CROP** | Farmer-crop → crop → category: the category depends on the crop (0 violations, 78 crops → 21 categories), not on the farmer-crop. |
| **FARMER_TYPE, RELATIONSHIP_TYPE** | Farmer → type/relationship text: the wording depends on the code of the type, so each moves to its own lookup. |
| **EROSION_LEVEL, PRODUCTION_TREND, MARKET_TYPE, STORAGE_FACILITY, SEED_SOURCE, SEED_TYPE, MEASURE_UNIT, PERIOD_WINDOW, CHANGE_REASON, USE_TYPE, LOSS_STAGE, PRACTICE** | Row → coded label: repeated text labels are controlled vocabularies (this is where spelling variants such as "Coperative" are caught); each label is stored once and referenced by id. |
| **Derived columns dropped** | `s2q21` (= `s2q19_3 + s2q20_2` in 100% of rows), `s2q25` (sum of its three parts), `s2q3` (count of crops on the plot) are determined by other non-key columns, so they are not stored (PL/SQL computes them). |

**Real rows — geography:**


PROVINCE

| province_id | province_name |
|---|---|
| 1 | East |
| 2 | Kigali |
| 3 | North |
| 4 | South |
| 5 | West |


DISTRICT (5 of 30)

| district_id | district_name | province_id |
|---|---|---|
| 1 | Bugesera | 1 |
| 2 | Burera | 3 |
| 3 | Gakenke | 3 |
| 4 | Gasabo | 2 |
| 5 | Gatsibo | 1 |


SEGMENT (3 of 1,509)

| segment_id | segment_no | district_id | stratum_id |
|---|---|---|---|
| 12001 | 1 | 4 | 3 |
| 52005 | 5 | 19 | 3 |
| 52008 | 8 | 19 | 3 |


**Real rows — crops:**

CROP_CATEGORY (5 of 21)

| category_id | category_name |
|---|---|
| 2 | Bush bean |
| 8 | Fruits |
| 11 | Maize |
| 20 | Vegetables |
| 3 | Cassava |


CROP (5 of 78)

| crop_id | crop_name | category_id |
|---|---|---|
| 3 | Avocado | 8 |
| 8 | Bush bean | 2 |
| 33 | Maize | 11 |
| 11 | Cassava | 3 |
| 73 | Tomato | 20 |


**Real rows — final FARMER, PLOT, FARMER_CROP, PLOT_CROP for the worked example:**


FARMER

| farmer_id | segment_id | farmer_no | farmer_type_id | gender | age | responded_himself |
|---|---|---|---|---|---|---|
| 10451 | 52008 | 1 | 1 |  |  | Yes |


FARMER_INTERVIEW

| farmer_id | interview_date |
|---|---|
| 10451 | 2024-07-25 |
| 10451 | 2024-07-27 |


PLOT (4 of 15)

| plot_id | farmer_id | plot_no | area_sqm | erosion_level_id | survey_weight |
|---|---|---|---|---|---|
| 12467 | 10451 | 1 | 14366.279 | 4 | 1 |
| 12474 | 10451 | 4 | 8871.0166 | 4 | 1 |
| 12471 | 10451 | 16 | 7495.9609 | 4 | 1 |
| 12472 | 10451 | 17 | 31839.357 | 4 | 1 |


FARMER_CROP (all 3)

| farmer_crop_id | farmer_id | crop_id | total_harvest_kg | trend_id | market_type_id | selling_price_per_kg | storage_facility_id | reported_total_loss_kg |
|---|---|---|---|---|---|---|---|---|
| 23676 | 10451 | 3 | 43319 | 5 | 1 | 130 |  | 300 |
| 23677 | 10451 | 8 | 3231 | 4 | 2 | 600 |  | 50 |
| 23678 | 10451 | 33 | 51703 | 4 | 2 | 260 | 3 | 40 |


PLOT_CROP (4 of 23)

| plot_crop_id | plot_id | farmer_crop_id | sowing_period_id | harvest_period_id | harvest_unit_id | harvested_kg | remaining_kg |
|---|---|---|---|---|---|---|---|
| 648 | 12467 | 23676 | 22 | 5 | 3 | 5580 | 651 |
| 649 | 12467 | 23677 | 18 | 10 | 3 | 987 | 0 |
| 653 | 12474 | 23678 | 18 | 14 | 3 | 3692 | 0 |
| 669 | 12471 | 23678 | 18 | 14 | 3 | 3447 | 0 |


CROP_LOSS (Avocado farmer-crop; only quantities > 0 are stored)

| farmer_crop_id | loss_stage | qty_kg |
|---|---|---|
| 23676 | Pests/insects (stage 2) | 4000 |
| 23676 | Fallen stalks (stage 4) | 2000 |
| 23676 | Packaging (stage 9) | 300 |


**Result: 30 tables, all in 3NF.** Every non-key column depends on the key, the whole key and nothing but the key. Many-to-many relationships are resolved by junction tables: **PLOT_CROP** (Plot ↔ Crop), **FARMER_CROP** (Farmer ↔ Crop), **PLOT_PRACTICE** (Plot ↔ Practice), **CROP_UTILISATION** (Farmer-crop ↔ Use), **CROP_LOSS** (Farmer-crop ↔ Loss stage), **FARMER_CROP_REASON** (Farmer-crop ↔ Reason) and **PLOT_CROP_SEED** (Plot-crop ↔ Seed type).

**Expected row counts after loading** (dry run on the real file; use to verify Phase IV): PROVINCE 5, DISTRICT 30, STRATUM 5, SEGMENT 1,509, FARMER_TYPE 4, RELATIONSHIP_TYPE 8, FARMER 14,333, FARMER_INTERVIEW (count to be calculated in Phase IV from distinct farmer-date combinations), PLOT 17,261, EROSION_LEVEL 4, PRACTICE 12, PLOT_PRACTICE 76,957, CROP_CATEGORY 21, CROP 78, FARMER_CROP 33,342, PLOT_CROP 35,584, PRODUCTION_TREND 7, MARKET_TYPE 4, STORAGE_FACILITY 5, PERIOD_WINDOW 22, MEASURE_UNIT 7, SEED_TYPE 2, SEED_SOURCE 7, PLOT_CROP_SEED 35,647, USE_TYPE 13, CROP_UTILISATION 85,598, LOSS_STAGE 10, CROP_LOSS 9,732, CHANGE_REASON 23, FARMER_CROP_REASON 36,505.

---

## 5. Raw field → target mapping (all 98 raw columns)

Conversion notes are the **Phase IV cleaning checklist**. "TRIM" = remove leading/trailing spaces; "→NUMBER/DATE" = text to Oracle type; "flag" = Yes/No to a Y/N code.


| Raw field | Target table.column | Conversion / reason |
|---|---|---|
| id | `PLOT_CROP.plot_crop_id` | Text → NUMBER; keep as primary key |
| Segment_ID | `SEGMENT.segment_id (also FARMER.segment_id)` | Text → NUMBER |
| s1q1 | `PROVINCE.province_name` | TRIM |
| s1q2 | `DISTRICT.district_name` | TRIM |
| s1q3 | `STRATUM.stratum_name` | TRIM (29,332 cells have a trailing space) |
| s1q4 | `SEGMENT.segment_no` | Text → NUMBER |
| s1q6 | `FARMER.farmer_no` | Text → NUMBER |
| s1q7 | `FARMER_TYPE.type_name` | Fix "Coperative", double space and trailing comma |
| s1q8 | `FARMER.gender` | 712 NULL; resolve 3 farmers with conflicting values |
| s1q9 | `FARMER.age` | Text → NUMBER; 723 NULL; review 10 ages < 18 and 163 ≥ 90; 7 farmers conflict |
| s1q14 | `FARMER.responded_himself` | Yes/No → flag; 9 farmers conflict |
| s2q1 | `PLOT.plot_no` | Text → NUMBER |
| s1q17 | `RELATIONSHIP_TYPE.relationship_name → FARMER.relationship_id` | Blank = farmer answered himself (NULL) |
| s1q17_o | `FARMER.relationship_other` | TRIM; free text |
| s2q2 | `PLOT.area_sqm` | Text → NUMBER; review 52 plots > 100 ha and 172 < 100 m² |
| s2q3 | **DROPPED** | Derivable (count of PLOT_CROP rows per plot); disagrees with the real count in 3,776 plots |
| s2q4 | `CROP.crop_name` | TRIM (21 cells) |
| s2q4_o | `FARMER_CROP.crop_other_name` | Unify spelling of the 33 typed names; 8 rows filled although crop is not "(specify)" |
| CropCategory | `CROP_CATEGORY.category_name (via CROP.category_id)` | TRIM |
| s2q5 | `PLOT_CROP.plants_total` | Text → NUMBER (perennials only) |
| s2q6 | `PLOT_CROP.plants_to_harvest` | Text → NUMBER (perennials only) |
| s2q7 | `PERIOD_WINDOW.period_label → PLOT_CROP.sowing_period_id` | Normalise spacing/punctuation (5,513 rows) |
| s2q8 | `PERIOD_WINDOW.period_label → PLOT_CROP.harvest_period_id` | Normalise spacing/punctuation (13,474 rows) |
| s2q9 | **DROPPED** | "Any plot" yes/no is derivable from the seed rows; conflicts in 23 farmer-crops |
| s2q10 | `SEED_SOURCE.source_name → PLOT_CROP_SEED.seed_source_id` | Only for improved seed rows |
| s2q10_o | `PLOT_CROP_SEED.seed_source_other` | TRIM; free text |
| s2q11 | `SEED_TYPE → one PLOT_CROP_SEED row per type` | "1&2" (70 rows) → two rows; blank (7) → no seed row |
| s2q12 | `PLOT_CROP.seed_current_season` | Yes/No → flag |
| s2q13_1 | `PLOT_CROP_SEED.unit_id (Traditional)` | "Not applicable (NA)" (2,974) → NULL |
| s2q13_2 | `PLOT_CROP_SEED.qty_sown (Traditional)` | Text → NUMBER |
| s2q14 | `PLOT_CROP_SEED.qty_purchased (Traditional)` | Text → NUMBER |
| s2q15 | `PLOT_CROP_SEED.amount_spent_rwf (Traditional)` | Text → NUMBER |
| s2q16_1 | `PLOT_CROP_SEED.unit_id (Improved)` | "Not applicable (NA)" (61) → NULL |
| s2q16_2 | `PLOT_CROP_SEED.qty_sown (Improved)` | Text → NUMBER |
| s2q17 | `PLOT_CROP_SEED.qty_purchased (Improved)` | Text → NUMBER; 278 improved-seed rows have no quantity |
| s2q18 | `PLOT_CROP_SEED.amount_spent_rwf (Improved)` | Text → NUMBER |
| s2q19_1 | `MEASURE_UNIT.unit_name → PLOT_CROP.harvest_unit_id` | TRIM |
| s2q19_2 | `PLOT_CROP.harvested_qty_unit` | Text → NUMBER |
| s2q19_3 | `PLOT_CROP.harvested_kg` | Text → NUMBER |
| s2q20_1 | `PLOT_CROP.remaining_qty_unit` | Text → NUMBER |
| s2q20_2 | `PLOT_CROP.remaining_kg` | Text → NUMBER |
| s2q21 | **DROPPED** | Derived: equals s2q19_3 + s2q20_2 in all rows |
| s2q22 | `FARMER_CROP.total_harvest_kg` | Text → NUMBER; farmer-crop level (repeats across plots) |
| s2q23 | `PRODUCTION_TREND.trend_name → FARMER_CROP.trend_id` | "0" (74 rows) is not a valid label → NULL |
| s2q24_a | `CHANGE_REASON → FARMER_CROP_REASON (order 1)` | Blank → no row |
| s2q24_b | `CHANGE_REASON → FARMER_CROP_REASON (order 2)` | Blank → no row |
| s2q24_c | `CHANGE_REASON → FARMER_CROP_REASON (order 3)` | Blank → no row |
| s2q25 | **DROPPED** | Derived total of s2q25_1..3 (disagrees in 505 rows) |
| s2q25_1 | `CROP_UTILISATION (use = Transformed - food)` | Text → NUMBER; store only > 0 |
| s2q25_2 | `CROP_UTILISATION (use = Transformed - drink)` | Text → NUMBER; store only > 0 |
| s2q25_3 | `CROP_UTILISATION (use = Transformed - other)` | Text → NUMBER; store only > 0 |
| s2q26 | `CROP_UTILISATION (use = Sold)` | Text → NUMBER; store only > 0 |
| s2q27 | `MARKET_TYPE.market_name → FARMER_CROP.market_type_id` | 2,783 rows sold > 0 but market blank |
| s2q28 | `FARMER_CROP.selling_price_per_kg` | Text → NUMBER; 2,496 blank and 300 zero when sold > 0 |
| s2q29 | `CROP_UTILISATION (use = Household consumption)` | Text → NUMBER; store only > 0 |
| s2q30 | `CROP_UTILISATION (use = Wage in kind)` | Text → NUMBER; store only > 0 |
| s2q31 | `CROP_UTILISATION (use = Farm rent)` | Text → NUMBER; store only > 0 |
| s2q32 | `CROP_UTILISATION (use = Gift)` | Text → NUMBER; store only > 0 |
| s2q33 | `CROP_UTILISATION (use = Exchanged)` | Text → NUMBER; store only > 0 |
| s2q34 | `CROP_UTILISATION (use = Kept as seed)` | Text → NUMBER; store only > 0 |
| s2q35 | `CROP_UTILISATION (use = Fodder)` | Text → NUMBER; store only > 0 |
| s2q36 | `CROP_UTILISATION (use = Stored)` | Text → NUMBER; store only > 0 |
| s2q37 | `STORAGE_FACILITY.facility_name → FARMER_CROP.storage_facility_id` | "12" (1 row) invalid → NULL |
| s2q38 | `FARMER_CROP.qty_public_storage_kg` | Text → NUMBER |
| s2q39 | `FARMER_CROP.reported_total_loss_kg` | Text → NUMBER; differs from the sum of stage losses in 6,209 rows — reconcile in Phase V |
| s2q40 | `CROP_UTILISATION (use = Other use)` | Text → NUMBER; store only > 0 |
| s2q41 | `CROP_LOSS (stage = Theft at farm)` | Text → NUMBER; store only > 0 |
| s2q42 | `CROP_LOSS (stage = Pests/insects)` | Text → NUMBER; store only > 0 |
| s2q43 | `CROP_LOSS (stage = Birds/animals)` | Text → NUMBER; store only > 0 |
| s2q44 | `CROP_LOSS (stage = Fallen stalks)` | Text → NUMBER; store only > 0 |
| s2q45 | `CROP_LOSS (stage = Harvesting)` | Text → NUMBER; store only > 0 |
| s2q46 | `CROP_LOSS (stage = Transport)` | Text → NUMBER; store only > 0 |
| s2q47 | `CROP_LOSS (stage = Storage)` | Text → NUMBER; store only > 0 |
| s2q48 | `CROP_LOSS (stage = Processing)` | Text → NUMBER; store only > 0 |
| s2q49 | `CROP_LOSS (stage = Packaging)` | Text → NUMBER; store only > 0 |
| s2q50 | `CROP_LOSS (stage = Sales)` | Text → NUMBER; store only > 0 |
| s3q1 | **DROPPED** | Farmer-level "any of your plots" answer, derivable from PLOT_PRACTICE; inconsistent within 152 farmers |
| s3q3 | `PLOT_PRACTICE (practice = Organic fertilizer used)` | Yes/No → flag; blank → no row |
| s3q7 | **DROPPED** | Farmer-level "any of your plots" answer, derivable from PLOT_PRACTICE; inconsistent within 198 farmers |
| s3q9 | `PLOT_PRACTICE (practice = Inorganic fertilizer used)` | Yes/No → flag; blank → no row |
| s3q16 | **DROPPED** | Farmer-level "any of your plots" answer, derivable from PLOT_PRACTICE; inconsistent within 18 farmers |
| s3q17 | `PLOT_PRACTICE (practice = Micro-nutrients used)` | Yes/No → flag; blank → no row |
| s3q18 | **DROPPED** | Farmer-level "any of your plots" answer, derivable from PLOT_PRACTICE; inconsistent within 193 farmers |
| s3q19 | `PLOT_PRACTICE (practice = Pesticide/fungicide used)` | Yes/No → flag; blank → no row |
| s4q1 | `EROSION_LEVEL.level_name → PLOT.erosion_level_id` | 1 blank → NULL |
| s4q2 | **DROPPED** | Farmer-level "any of your plots" answer, derivable from PLOT_PRACTICE; inconsistent within 162 farmers |
| s4q3 | `PLOT_PRACTICE (practice = Anti-erosion activity on plot)` | Yes/No → flag; blank → no row |
| s4q4 | `PLOT_PRACTICE (practice = Anti-erosion done this season)` | Yes/No → flag; blank → no row |
| s4q6 | `PLOT_PRACTICE (practice = In land-consolidation site)` | Yes/No → flag; blank → no row |
| s4q8 | **DROPPED** | Farmer-level "any of your plots" answer, derivable from PLOT_PRACTICE; inconsistent within 20 farmers |
| s4q9 | `PLOT_PRACTICE (practice = Mechanical equipment used)` | Yes/No → flag; blank → no row |
| s4q10_1 | `PLOT_PRACTICE (practice = Ploughing animals (oxen))` | Yes/No → flag; blank → no row |
| s4q11_1 | `PLOT_PRACTICE (practice = Ploughing tractor)` | Yes/No → flag; blank → no row |
| s4q12_1 | `PLOT_PRACTICE (practice = Other mechanical equipment)` | Yes/No → flag; blank → no row |
| s4q14 | **DROPPED** | Farmer-level "any of your plots" answer, derivable from PLOT_PRACTICE; inconsistent within 84 farmers |
| s4q15 | `PLOT_PRACTICE (practice = Irrigated)` | Yes/No → flag; blank → no row |
| s5q12 | `FARMER_INTERVIEW.interview_date` | Text dd/mm/yyyy → DATE; preserve each distinct date for each farmer (71 farmers have multiple recorded dates) |
| plot_weight | `PLOT.survey_weight` | Text → NUMBER |


87 of 98 raw fields are mapped; 11 are marked as dropped (s2q3, s2q9, s2q21, s2q25, s3q1, s3q7, s3q16, s3q18, s4q2, s4q8, s4q14) with the reasons and data-quality caveats recorded above. The interview date field `s5q12` is mapped to `FARMER_INTERVIEW.interview_date`, preserving multiple dates for the same farmer. The untouched raw file is kept in `data/raw/`.


---

## 6. In-class demo — where every value of one raw record ends up

Raw record **`id` = 653** (Segment 52008, farmer 1, plot 4, Maize). Ids in brackets are illustrative surrogate keys.


| Raw field(s) | Value in raw record 653 | Ends up in (3NF) |
|---|---|---|
| Segment_ID | 52008 | SEGMENT.segment_id = 52008 |
| s1q1 | East | PROVINCE.province_name (province_id 1) via DISTRICT.province_id |
| s1q2 | Nyagatare | DISTRICT.district_name (district_id 19) via SEGMENT.district_id |
| s1q3 | Large Scale Farmer/LSF | STRATUM.stratum_name (stratum_id 3) via SEGMENT.stratum_id |
| s1q4 | 8 | SEGMENT.segment_no = 8 |
| s1q6 | 1 | FARMER.farmer_no = 1 (farmer_id 10451) |
| s1q7 | Large scale  farmer as Coperative/Company/Association | FARMER_TYPE.type_name (id 1) via FARMER.farmer_type_id |
| s1q8, s1q9, s1q17 | (blank) | FARMER.gender, FARMER.age, FARMER.relationship_id = NULL |
| s1q14 | Yes | FARMER.responded_himself = Y |
| s5q12 | 27/07/2024 | FARMER_INTERVIEW row: farmer_id 10451, interview_date = 2024-07-27 (text → DATE) |
| s2q1 | 4 | PLOT.plot_no = 4 (plot_id 12474) |
| s2q2 | 8871.0166 | PLOT.area_sqm = 8871.0166 |
| s4q1 | Very Low (Splash erosion) | EROSION_LEVEL (id 4) via PLOT.erosion_level_id |
| plot_weight | 1 | PLOT.survey_weight = 1 |
| s3q3, s3q9, s3q19, s4q3, s4q4, s4q6, s4q9 | Yes, Yes, Yes, Yes, No, No, No | 7 PLOT_PRACTICE rows (plot_id, practice_id, is_used) |
| s2q4 | Maize | CROP.crop_name (crop_id 33); FARMER_CROP row farmer_crop_id 23678 |
| CropCategory | Maize | CROP_CATEGORY.category_name (id 11) via CROP.category_id |
| id | 653 | PLOT_CROP.plot_crop_id = 653 (plot_id 12474, farmer_crop_id 23678) |
| s2q7 / s2q8 | Between 16-28/02 / Between 01-15/07 | PERIOD_WINDOW ids 18 / 14 via PLOT_CROP.sowing_period_id / harvest_period_id |
| s2q11, s2q12 | Improved seeds, Yes | one PLOT_CROP_SEED row (seed_type = Improved); PLOT_CROP.seed_current_season = Y |
| s2q10 | Agro dealers | SEED_SOURCE (id 2) via PLOT_CROP_SEED.seed_source_id |
| s2q16_1, s2q16_2, s2q17, s2q18 | Kg, 18, 18, 18000 | PLOT_CROP_SEED.unit_id, qty_sown, qty_purchased, amount_spent_rwf |
| s2q19_1, s2q19_2, s2q19_3 | Kg, 3692, 3692 | PLOT_CROP.harvest_unit_id, harvested_qty_unit, harvested_kg |
| s2q20_1, s2q20_2 | 0, 0 | PLOT_CROP.remaining_qty_unit, remaining_kg (0) |
| s2q21 | 3692 | not stored (= 3692 + 0, derived) |
| s2q22 | 51703 | FARMER_CROP.total_harvest_kg = 51703 (farmer_crop_id 23678; same value on all of farmer 1's Maize plots) |
| s2q23 | Was decreased | PRODUCTION_TREND (id 4) via FARMER_CROP.trend_id |
| s2q24_a | Insufficient rainfall | FARMER_CROP_REASON row (reason_order 1, reason_id 13) |
| s2q25_1, s2q25_3 | 294, 126 | CROP_UTILISATION rows: Transformed-food 294, Transformed-other 126 (s2q25 = 420 not stored) |
| s2q26, s2q27, s2q28 | 50403, Farm/Home, 260 | CROP_UTILISATION row Sold = 50403; MARKET_TYPE (id 2); FARMER_CROP.selling_price_per_kg = 260 |
| s2q29, s2q32, s2q35, s2q36 | 294, 700, 126, 140 | CROP_UTILISATION rows: Household, Gift, Fodder, Stored |
| s2q30, s2q31, s2q33, s2q34, s2q38, s2q40 | 0 | no row (zero) / FARMER_CROP.qty_public_storage_kg = 0 |
| s2q37 | Own storage | STORAGE_FACILITY (id 3) via FARMER_CROP.storage_facility_id |
| s2q39 | 40 | FARMER_CROP.reported_total_loss_kg = 40 |
| s2q48 | 40 | CROP_LOSS row (farmer_crop_id 23678, stage Processing, qty_kg 40); all other stages 0 → no row |
| s2q3, s2q9, s3q1, s3q7, s3q16, s3q18, s4q2, s4q8, s4q14 | 2, Yes, Yes, … | dropped (derivable) — see section 5 |

