**Student** | NTWARI Chris David |
**Student ID** | 29378 |
**Project:** AgriMonitor Rwanda  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Academic Year:** 2026–2027  
**Semester:** I  
**Group:** Monday (Group I)

#  AgriMonitor Rwanda
### Rwanda Crop Production, Utilisation & Post-Harvest Loss Monitoring System

<p align="center">

**A Relational Database Solution for Agricultural Survey Data Management and Reporting**

</p>

---

## 1. Project Overview

**AgriMonitor Rwanda** is an Oracle-based relational database project developed to organise, manage, validate and analyse agricultural survey data relating to crop production, crop utilisation and post-harvest losses in Rwanda.

The system transforms raw agricultural survey records into structured, related and validated database information. It provides a foundation for agricultural data reporting, production monitoring, utilisation analysis and post-harvest loss assessment.

The database was designed around a normalised relational model and implemented using Oracle SQL and PL/SQL.

## 2. Project Objectives

- Establish a structured relational database for agricultural survey information.
- Maintain accurate records of provinces, districts, segments, farmers, plots and crops.
- Monitor crop production, harvesting, seed use and agricultural practices.
- Record crop utilisation across different household and market uses.
- Monitor post-harvest losses at different stages.
- Enforce data integrity using primary keys, foreign keys, unique constraints and check constraints.
- Support reporting and analysis through SQL queries and database views.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Oracle Database | Relational database platform |
| Oracle SQL | Database creation, querying and data manipulation |
| PL/SQL | Database programming and integrity logic |
| Oracle SQL Developer | Database development and administration |
| Draw.io | Entity Relationship Diagram design |
| Git & GitHub | Project version control and documentation |

## 4. Database Architecture

The database uses a relational design organised around geographical information, farmers, agricultural plots, crops, production, utilisation and post-harvest losses.

Its 30 tables include:

- **Geographical entities:** PROVINCE, DISTRICT, STRATUM and SEGMENT.
- **Farmer entities:** FARMER, FARMER_TYPE, RELATIONSHIP_TYPE and FARMER_INTERVIEW.
- **Land and practice entities:** PLOT, EROSION_LEVEL, PRACTICE and PLOT_PRACTICE.
- **Crop production entities:** CROP, CROP_CATEGORY, FARMER_CROP and PLOT_CROP.
- **Seed entities:** SEED_TYPE, SEED_SOURCE and PLOT_CROP_SEED.
- **Reference entities:** PERIOD_WINDOW, MEASURE_UNIT, MARKET_TYPE, STORAGE_FACILITY and PRODUCTION_TREND.
- **Utilisation and loss entities:** CROP_UTILISATION, USE_TYPE, CROP_LOSS and LOSS_STAGE.
- **Additional supporting entities:** CHANGE_REASON and FARMER_CROP_REASON.

The design resolves many-to-many relationships through associative tables and applies referential integrity across related records.

## 5. Key Database Features

### Relational Integrity
- Primary keys identify records uniquely.
- Foreign keys maintain relationships between tables.
- Unique constraints prevent duplicate business identifiers.
- Check constraints enforce valid data values.
- Named constraints support database maintenance and verification.

### Referential Delete Rules
The database implements:
- `ON DELETE CASCADE`
- `ON DELETE SET NULL`
- Default `NO ACTION` behaviour

These rules preserve appropriate parent-child relationships and protect referenced records.

### Indexing
Indexes were created for foreign-key columns and commonly searched attributes. Indexes are stored in the dedicated `AGRIMON_IDX` tablespace.

Execution plans were compared to demonstrate the use of an index range scan instead of a full table scan for the tested farmer lookup.

### Reporting Views

Three reporting views were implemented:

- `VW_CROP_PRODUCTION_REPORT` — combines related crop production information.
- `VW_CROP_PRODUCTION_SUMMARY` — provides grouped production summaries.
- `VW_FARMER_CROP_READONLY` — provides a protected reporting view using `WITH READ ONLY`.

## 6. Data Import and Processing

The agricultural survey dataset was imported into the `STG_CROP_RAW` staging table.

The staging process included:

1. Importing raw survey data.
2. Trimming unnecessary spaces.
3. Standardising inconsistent spelling.
4. Validating date and numeric fields.
5. Checking duplicate identifiers and missing key values.
6. Loading cleaned records into the final relational tables in parent-first order.

The staging table preserves the raw source values as text before conversion and loading into the final database structure.

## 7. Validation Results

The following results were obtained during Phase IV validation:

| Validation item | Result |
|---|---:|
| Database tables | 30 |
| Enabled and validated constraints | 141 |
| Staging records | 35,584 |
| Farmer-crop mapping records | 35,584 |
| Farmer records | 14,333 |
| Farmer-crop records | 33,333 |
| Plot-crop records | 35,584 |
| Crop utilisation records | 85,582 |
| Crop loss records | 9,732 |
| Orphan records in eight tested relationships | 0 |
| Reporting views | 3 |

All 141 reported constraints were enabled and validated. The eight final orphan-record checks returned zero.

## 8. Project Structure

```text
AgriMonitor_Rwanda/
│
├── README.md
│
├── docs/
│   └── design/
│       ├── erd.png
│       └── data_dictionary.md
│
├── database/
│   ├── ddl/
│   │   ├── 01_create_tables.sql
│   │   ├── 02_constraints.sql
│   │   ├── 03_indexes.sql
│   │   └── 04_views.sql
│   │
│   ├── dml/
│   │   ├── 05_staging_load.sql
│   │   ├── 06_clean.sql
│   │   └── 07_load_tables.sql
│   │
│   └── tests/
│       ├── 08_constraint_tests.sql
│       ├── 09_cascade_tests.sql
│       └── 10_validation.sql
│
├── queries/
│   └── 10_index_execution_plan_comparison.sql
│
└── screenshots/
    └── Database implementation and validation evidence
```

## 9. Database Environment

| Configuration | Value |
|---|---|
| Database platform | Oracle Database |
| PDB | MON_29378_NTWARI_AGRIM_DB |
| Database schema | NTWARI_ADMIN |
| Data tablespace | AGRIMON_DATA |
| Index tablespace | AGRIMON_IDX |
| Temporary tablespace | AGRIMON_TEMP |

## 10. Implementation Scope

This repository documents the database design and implementation work for the AgriMonitor Rwanda project, including its relational model, data dictionary, database scripts, data-loading procedures, integrity controls, reporting views and validation evidence.

The implementation is intended to support structured agricultural survey data management and reliable SQL-based reporting.

---

**Project:** AgriMonitor Rwanda  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Academic Year:** 2026–2027  
**Semester:** I  
**Group:** Monday (Group I)

