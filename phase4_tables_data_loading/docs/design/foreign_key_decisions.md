
# AgriMonitor Rwanda
## Task 4: Foreign-Key Decisions and Referential Integrity

---

## 1. Foreign-Key Decision Table

The following table identifies all 32 foreign-key relationships in the AgriMonitor Rwanda database and specifies the selected deletion rule for each relationship.

| No. | Parent Table | Child Table | Foreign-Key Column | ON DELETE Rule |
|---:|---|---|---|---|
| 1 | PROVINCE | DISTRICT | province_id | NO ACTION |
| 2 | DISTRICT | SEGMENT | district_id | NO ACTION |
| 3 | STRATUM | SEGMENT | stratum_id | NO ACTION |
| 4 | SEGMENT | FARMER | segment_id | NO ACTION |
| 5 | FARMER_TYPE | FARMER | farmer_type_id | NO ACTION |
| 6 | RELATIONSHIP_TYPE | FARMER | relationship_id | SET NULL |
| 7 | FARMER | FARMER_INTERVIEW | farmer_id | CASCADE |
| 8 | FARMER | PLOT | farmer_id | NO ACTION |
| 9 | EROSION_LEVEL | PLOT | erosion_level_id | SET NULL |
| 10 | PLOT | PLOT_PRACTICE | plot_id | CASCADE |
| 11 | PRACTICE | PLOT_PRACTICE | practice_id | NO ACTION |
| 12 | CROP_CATEGORY | CROP | category_id | NO ACTION |
| 13 | FARMER | FARMER_CROP | farmer_id | NO ACTION |
| 14 | CROP | FARMER_CROP | crop_id | NO ACTION |
| 15 | PRODUCTION_TREND | FARMER_CROP | trend_id | SET NULL |
| 16 | MARKET_TYPE | FARMER_CROP | market_type_id | SET NULL |
| 17 | STORAGE_FACILITY | FARMER_CROP | storage_facility_id | SET NULL |
| 18 | FARMER_CROP | FARMER_CROP_REASON | farmer_crop_id | CASCADE |
| 19 | CHANGE_REASON | FARMER_CROP_REASON | reason_id | NO ACTION |
| 20 | FARMER_CROP | CROP_UTILISATION | farmer_crop_id | CASCADE |
| 21 | USE_TYPE | CROP_UTILISATION | use_type_id | NO ACTION |
| 22 | FARMER_CROP | CROP_LOSS | farmer_crop_id | CASCADE |
| 23 | LOSS_STAGE | CROP_LOSS | loss_stage_id | NO ACTION |
| 24 | PLOT | PLOT_CROP | plot_id | NO ACTION |
| 25 | FARMER_CROP | PLOT_CROP | farmer_crop_id | NO ACTION |
| 26 | PERIOD_WINDOW | PLOT_CROP | sowing_period_id | SET NULL |
| 27 | PERIOD_WINDOW | PLOT_CROP | harvest_period_id | SET NULL |
| 28 | MEASURE_UNIT | PLOT_CROP | harvest_unit_id | SET NULL |
| 29 | PLOT_CROP | PLOT_CROP_SEED | plot_crop_id | CASCADE |
| 30 | SEED_TYPE | PLOT_CROP_SEED | seed_type_id | NO ACTION |
| 31 | SEED_SOURCE | PLOT_CROP_SEED | seed_source_id | SET NULL |
| 32 | MEASURE_UNIT | PLOT_CROP_SEED | unit_id | SET NULL |

### Summary of Selected Delete Rules

| Delete Rule | Number of Relationships |
|---|---:|
| ON DELETE CASCADE | 6 |
| ON DELETE SET NULL | 10 |
| NO ACTION | 16 |
| **Total** | **32** |

---

## 2. Explanation of Delete Rules

### 2.1 ON DELETE CASCADE

When a parent record is deleted, Oracle automatically deletes all child records that reference that parent. This rule is appropriate when child records depend entirely on their parent and have no meaningful independent existence. In this database, it is applied to relationships such as FARMER and FARMER_INTERVIEW. It prevents orphaned child records and maintains referential integrity.

### 2.2 ON DELETE SET NULL

When a parent record is deleted, Oracle retains the child record but changes its corresponding foreign-key value to NULL. This rule is appropriate for optional relationships where the child can remain meaningful without the parent reference. It is applied to relationships such as RELATIONSHIP_TYPE and FARMER. The affected foreign-key columns must therefore allow NULL values.

### 2.3 NO ACTION

When a parent record is referenced by existing child records, Oracle rejects the deletion. The dependent child records must first be handled before the parent can be deleted. This rule protects important relationships and prevents accidental loss of referential integrity. It is applied to relationships such as PROVINCE and DISTRICT.

---

## 3. Demonstration of Delete Rules

The following tests use controlled records to demonstrate the actual behaviour of the three foreign-key deletion rules. Existing project records are not used for destructive testing.

### 3.1 ON DELETE CASCADE Demonstration

**Relationship:** FARMER → FARMER_INTERVIEW

**Test procedure:**

1. Insert a test farmer into FARMER.
2. Insert an interview record referencing that farmer into FARMER_INTERVIEW.
3. Query FARMER_INTERVIEW to confirm that the child record exists.
4. Delete the test farmer.
5. Query FARMER_INTERVIEW again to verify that the child record has been automatically deleted.

**Expected result:** The parent farmer is deleted, and its dependent interview record is automatically deleted by Oracle.

**Actual result:** To be recorded after executing the test.

### 3.2 ON DELETE SET NULL Demonstration

**Relationship:** RELATIONSHIP_TYPE → FARMER

**Test procedure:**

1. Insert a test relationship type into RELATIONSHIP_TYPE.
2. Insert a test farmer referencing that relationship type.
3. Query FARMER to confirm the relationship_id value.
4. Delete the test relationship type.
5. Query FARMER again to verify that the farmer remains and relationship_id is NULL.

**Expected result:** The parent relationship type is deleted, while the farmer record remains with a NULL relationship_id.

**Actual result:** To be recorded after executing the test.

### 3.3 NO ACTION Demonstration

**Relationship:** PROVINCE → DISTRICT

**Test procedure:**

1. Insert a test province into PROVINCE.
2. Insert a district referencing that province.
3. Attempt to delete the province.
4. Observe the Oracle error.
5. Query both tables to confirm that the records remain.

**Expected result:** Oracle rejects the deletion because a district still references the province.

**Expected Oracle error:**

`ORA-02292: integrity constraint violated - child record found`

**Actual result:** To be recorded after executing the test.

---

## 4. Handling Key Updates in Oracle

Oracle does not support `ON UPDATE CASCADE` for foreign-key constraints. Therefore, primary-key values are treated as stable identifiers and should not normally be changed after creation. If a key update is unavoidable, dependent child records must be updated in a controlled transaction before updating the parent key. All changes must preserve referential integrity, and surrogate primary keys help avoid the need to modify referenced identifiers.

---

## 5. Implementation Reference

The foreign-key constraints and their deletion rules are implemented in the existing SQL script:

`database/ddl/02_constraints.sql`

The implementation uses:

- `ON DELETE CASCADE` for fully dependent child records.
- `ON DELETE SET NULL` for optional relationships.
- The default Oracle `NO ACTION` behaviour for relationships where parent deletion must be prevented while child records exist.

The implementation is verified through Oracle's `USER_CONSTRAINTS` data dictionary view.

### Verification Query

```sql
SELECT
    constraint_name,
    table_name,
    r_constraint_name,
    delete_rule,
    status,
    validated
FROM user_constraints
WHERE constraint_type = 'R'
ORDER BY table_name, constraint_name;
```

This query displays the foreign-key names, child tables, referenced constraints, deletion rules, and constraint validation status.

---

## 6. Conclusion

The AgriMonitor Rwanda database uses 32 foreign-key relationships with three deletion strategies: CASCADE, SET NULL, and NO ACTION. These rules ensure that dependent records are handled appropriately, optional relationships are preserved where possible, and important parent records cannot be deleted while referenced by child records. The controlled tests demonstrate how Oracle enforces referential integrity when parent records are deleted.
