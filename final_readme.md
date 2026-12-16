# AgriMonitor Rwanda
## Crop Production, Utilisation and Post-Harvest Loss Monitoring System

**Course:** INSY 8311 – Database Development with PL/SQL  
**Student:** NTWARI CHRIS DAVID  
**Student ID:** 29378  
**Group:** Monday (Group I)  
**Lecturer:** Eric Maniraguha  
**Academic Year:** 2026–2027, Semester I  
**Oracle PDB:** `MON_29378_NTWARI_AGRIMON_DB`

**GitHub Repository:** [AgriMonitor Rwanda](https://github.com/ntwarichrisdavid730-a11y/ntwari_29378_agriMonitor)

---

## 1. Project Overview

AgriMonitor Rwanda is an Oracle database development project designed to organise, validate and analyse agricultural crop production, utilisation and post-harvest loss information in Rwanda.

The project uses historical agricultural survey data from the National Institute of Statistics of Rwanda (NISR). The data is structured in an Oracle relational database and processed using SQL and PL/SQL.

The system supports agricultural data management through database tables, integrity constraints, procedures, functions, packages, analytical queries, triggers, auditing and automated post-harvest loss alerts.

The project was developed through seven phases, from initial research and business process modelling to database implementation, advanced PL/SQL programming, security, innovation and final documentation.

## 2. Problem Statement

Agricultural production and post-harvest loss information must be organised and validated before it can support reliable analysis and decision-making.

Fragmented data, missing values, inconsistent records and limited automated monitoring can make it difficult to identify production patterns, understand crop utilisation and detect records with unusually high post-harvest losses.

AgriMonitor Rwanda addresses these challenges by implementing a structured Oracle database with data validation, controlled business operations, analytical processing, auditing and automated loss alerts.

## 3. Project Objectives

The main objective is to develop an Oracle database system for monitoring crop production, utilisation and post-harvest losses in Rwanda.

Specific objectives are to:

1. Analyse and organise historical agricultural survey data.
2. Design a relational database using normalisation and appropriate relationships.
3. Create and manage an Oracle Pluggable Database for the project.
4. Implement database tables, constraints, indexes and views.
5. Clean, validate and load agricultural data into the database.
6. Develop PL/SQL procedures, functions, packages and analytical queries.
7. Implement database security rules, triggers and auditing.
8. Develop an automated post-harvest loss alert system.
9. Document the database implementation and demonstrate its operation.

## 4. Data Source and Dataset Description

### 4.1 Dataset information

| Item | Description |
|---|---|
| Dataset | Season B: Crop Production |
| Source | National Institute of Statistics of Rwanda (NISR) |
| Platform | Rwanda Data Sharing Platform |
| File | `sas_2024_seasonB_production.csv` |
| Format | CSV |
| Survey period | March–June 2024 |
| Agricultural season | Season B 2023/2024 |
| Original records | 35,584 |
| Original columns | 98 |
| Geographic coverage | 5 provinces and 30 districts |

**Dataset source:** [NISR – Season B: Crop Production](https://data.gov.rw/datasets/eb96d559-71aa-430e-b00c-09da8fbeaf1a)

The dataset is documented in [`phase2_data_design/data/dataset_card.md`](phase2_data_design/data/dataset_card.md).

### 4.2 Licence and attribution

The dataset card records that the data is provided under the Rwanda Data Sharing Platform's data usage terms, which permit use, sharing and adaptation with appropriate attribution. Users must not imply that NISR endorses this project.

Attribution:

National Institute of Statistics of Rwanda. (2026). *Season B: Crop Production* [Dataset]. Rwanda Data Sharing Platform. Retrieved November 13, 2026.

### 4.3 Initial data quality findings

The initial assessment recorded:

- 35,584 records and 98 columns.
- 866,751 missing cells (24.85%).
- No exact duplicate rows.
- 108 negative values in the `s2q47` storage-loss field.
- 21 crop-name entries containing trailing spaces.

These findings informed the data cleaning and validation activities. The original raw dataset was retained separately from the processing activities.

**Important limitation:** The dataset represents historical survey observations, not live or real-time farm conditions.

## 5. Business Process Modelling – Phase I

The selected business process is:

**Agricultural Data Import, Validation and Post-Harvest Loss Monitoring.**

The process begins with the NISR agricultural dataset. A System Administrator imports the data and checks its format. A Data Officer reviews and validates the records. Valid data is stored in Oracle, where PL/SQL processes calculate production and post-harvest loss indicators. Agricultural analysts and decision-makers review the reports and alerts to support planning.

### Business process actors

1. NISR / Agricultural Data Source
2. System Administrator
3. Data Officer
4. Oracle Database
5. PL/SQL Processing System
6. Agricultural Analyst / Decision-maker

**Modelling tool:** diagrams.net (draw.io)

**Supporting files:**  
- [Business process diagram](phase1_business_modeling/docs/business%20processes/business_process_diagram.pdf)
- [Business process explanation](phase1_business_modeling/docs/business%20processes/business_process_explanation_pdf.pdf)

## 6. Database Design – Phase II

The database design applies relational modelling and normalisation to organise agricultural information and reduce unnecessary duplication.

The design documentation includes:

- Entity Relationship Diagram (ERD).
- Logical data dictionary.
- Normalisation documentation.
- Dataset card and variable metadata.

**Design files:**
- [ERD](phase2_data_design/docs/design/erd.pdf)
- [Data dictionary](phase2_data_design/docs/design/data_dictionary.md)
- [Normalisation documentation](phase2_data_design/docs/design/normalization.md)

The implemented database design and additional data dictionary are also available under `phase4_tables_data_loading/docs/design/`.

## 7. Oracle PDB Creation – Phase III

The project database was created and configured as an Oracle Pluggable Database.

**PDB name:** `MON_29378_NTWARI_AGRIMON_DB`

Phase III includes scripts for:

- PDB creation.
- Database user creation.
- Tablespace configuration.
- Archive log configuration.
- Database setup verification.

The scripts and supporting evidence are stored in:

`phase3_pdb_creation/database/`

The PDB creation scripts are setup scripts. They should not be rerun against an already configured project database without first checking the existing database state.

## 8. Tables, Data Loading and Validation – Phase IV

Phase IV implemented the relational database structure and loaded the agricultural data.

The work includes:

- Table creation.
- Primary key and foreign key constraints.
- Additional integrity constraints.
- Index creation and verification.
- Views for reporting and data access.
- Staging table preparation.
- Data cleaning and transformation.
- Loading data into target tables.
- Validation and query testing.

The implementation scripts are organised under:

- `phase4_tables_data_loading/docs/database/DDL/`
- `phase4_tables_data_loading/docs/database/DML/`
- `phase4_tables_data_loading/docs/querries/`

Supporting documentation and screenshots are stored in the same Phase IV folder.

## 9. PL/SQL Development – Phase V

Phase V implemented database business logic using stored procedures, functions, packages, explicit cursors and analytical SQL.

### 9.1 Stored procedures

| Procedure | Purpose |
|---|---|
| `PRC_UPDATE_CROP_PRODUCTION` | Updates crop production information. |
| `PRC_RECORD_CROP_LOSS` | Records crop loss at a specified loss stage. |
| `PRC_UPDATE_CROP_UTILISATION` | Updates crop utilisation information. |
| `PRC_BULK_CROP_PROCESSING` | Processes crop loss information using an explicit cursor and BULK COLLECT. |

### 9.2 Functions

| Function | Purpose |
|---|---|
| `FN_TOTAL_CROP_LOSS` | Calculates total recorded crop loss. |
| `FN_LOSS_PERCENTAGE` | Calculates crop loss as a percentage of harvest. |
| `FN_CROP_NAME` | Retrieves the crop name for a production record. |

### 9.3 Package

`PKG_CROP_MONITOR` groups crop-monitoring procedures and functions. It also includes the private helper `PRV_VALIDATE_QUANTITY` for quantity validation.

### 9.4 Analytical queries

Four analytical queries were implemented:

1. `RANK()` – ranks farmers by production within districts.
2. `LAG()` – compares a farmer's production with the preceding farmer.
3. `SUM() OVER()` – calculates cumulative production within districts.
4. `RANK()` – ranks crops by total production.

### 9.5 Testing

Testing included normal, invalid and edge cases for procedures and functions, package compilation checks, cursor processing and transaction control using COMMIT and ROLLBACK.

Implementation scripts, tests and evidence are available under `phase5_plsql_development/`.

## 10. Triggers, Security and Auditing – Phase VI

Phase VI introduced database-level controls and auditing.

### 10.1 Restricted-day business rule

Employee data modification is restricted on weekdays (Monday to Friday) and on configured public holidays.

The `HOLIDAYS` table stores public holiday dates. The `FN_CHECK_RESTRICTED_DAY` function checks whether a date is restricted.

### 10.2 Triggers

Two security triggers were implemented:

- `TRG_FARMER_CROP_SECURITY` – protects INSERT, UPDATE and DELETE operations on `FARMER_CROP`.
- `CT_CROP_LOSS_SECURITY` – protects operations on `CROP_LOSS` using a compound trigger.

The triggers enforce the configured restrictions and provide clear denial messages.

### 10.3 Auditing

The `AUDIT_LOG` table stores information about database operations, including the user, date, table, operation and result.

The `PRC_WRITE_AUDIT_LOG` procedure supports audit recording.

### 10.4 Access control

The employee account was tested with read access, while direct DML operations were denied due to insufficient privileges.

### 10.5 SQL injection demonstration

The project demonstrated the risk of unsafe SQL construction using an `OR 1=1` condition. A bind-variable example was also tested to demonstrate safer parameter handling.

The unsafe example demonstrated the vulnerability; it was not a successful database-level blocking test.

### 10.6 Performance tracing

SQL Trace and TKPROF were used to capture and review two transactions.

Scripts, reports and evidence are stored in `phase6_triggers_auditing/`.

**Implementation scope:** The restricted-day triggers protect `FARMER_CROP` and `CROP_LOSS`; they do not cover every table in the database.

## 11. Innovation – Phase VII

### Smart Post-Harvest Loss Alert System

The innovation analyses recorded crop production and detailed post-harvest loss data to identify production records whose calculated loss percentages meet or exceed a configurable threshold.

The system uses:

- Oracle PL/SQL for loss calculations and alert generation.
- `ALERT_THRESHOLD` to store configurable alert thresholds.
- `LOSS_ALERT` to store generated alerts.
- `SP_GENERATE_LOSS_ALERTS` to calculate loss percentages and generate qualifying alerts.
- `DBMS_SCHEDULER` to schedule periodic execution.

The initial configured threshold is **20%**.

The scheduler job is named `JOB_GENERATE_LOSS_ALERTS` and is configured to execute hourly.

### Implementation results

| Indicator | Result |
|---|---:|
| FARMER_CROP records | 9,732 |
| CROP_LOSS records | 33,333 |
| Records with valid loss percentages | 32,527 |
| Average recorded loss percentage | 10.16% |
| Highest calculated loss percentage | 12,000% |
| Active alert threshold | 20% |
| Alerts generated | 2,711 |

Duplicate prevention was tested so that the same production record and threshold do not generate repeated alerts.

**Data quality consideration:** Some calculated loss percentages exceed 100%. These values require investigation and should not automatically be interpreted as valid agricultural outcomes. The project also identified differences between reported total loss and the sum of detailed loss records.

**Dashboard status:** Power BI is a planned presentation option. A live dashboard connection is not claimed as implemented in this repository.

See [`phase7_final_documentation/innovation/`](phase7_final_documentation/innovation/) for the innovation README, source scripts and supporting evidence.

## 12. Data Pipeline

The project data pipeline follows eight main stages:

1. **Data source:** Historical NISR Season B crop production dataset.
2. **Data quality and design:** Dataset assessment, modelling, ERD and data dictionary.
3. **Oracle database:** PDB, relational tables, constraints and indexes.
4. **Data cleaning and loading:** Staging, transformation, cleaning and loading.
5. **Business logic:** PL/SQL procedures, functions, packages and analytical queries.
6. **Security and auditing:** Triggers, access control, restricted-day rules and audit logging.
7. **Innovation:** Automated post-harvest loss alert generation.
8. **Final results:** Validated data, analytical outputs, audit records and generated alerts.

The pipeline diagram is stored under:

`phase7_final_documentation/docs/pipeline/data_pipeline.drawio.png`

## 13. How to Run the Project

### Requirements

- Oracle Database with support for Pluggable Databases.
- Oracle SQL Developer or another compatible Oracle SQL client.
- Access to the project PDB.
- The project CSV dataset for the data-loading stage.

### Execution order

The project was developed in the following phase order:

| Order | Phase | Main location |
|---|---|---|
| 1 | Research proposal and dataset assessment | `phase0_research_proposal/` |
| 2 | Business process modelling | `phase1_business_modeling/` |
| 3 | Data design | `phase2_data_design/` |
| 4 | PDB creation and configuration | `phase3_pdb_creation/database/setup/` |
| 5 | Tables, constraints, indexes and views | `phase4_tables_data_loading/docs/database/DDL/` |
| 6 | Cleaning and data loading | `phase4_tables_data_loading/docs/database/DML/` |
| 7 | PL/SQL development and tests | `phase5_plsql_development/` |
| 8 | Triggers, security and auditing | `phase6_triggers_auditing/` |
| 9 | Innovation alert system | `phase7_final_documentation/innovation/source files/` |

### Important execution notes

1. Review the README and documentation in each phase before running its scripts.
2. Connect to the correct Oracle PDB before executing database scripts.
3. Run setup and DDL scripts before dependent data-loading and PL/SQL scripts.
4. Run scripts in their numbered order where numbering is provided.
5. Check the script headers and prerequisites before execution.
6. Do not rerun PDB creation, table-drop or reset scripts on an existing database unless intentionally rebuilding it.
7. The innovation script `07_correct_loss_alert_table.sql` drops and recreates `LOSS_ALERT`; do not rerun it after generating alerts unless intentionally resetting the innovation data.
8. Execute test scripts only after the objects they depend on have been created.
9. Verify object compilation and test results in Oracle SQL Developer.

The scripts are provided for review and reproduction. Execution may require adapting local Oracle paths, privileges and connection settings.

## 14. Challenges and Limitations

### Data quality

The source dataset contains missing values and inconsistent or potentially invalid quantity values. These required assessment and validation during data preparation.

### Loss calculation differences

The reported total loss in `FARMER_CROP` does not always equal the sum of detailed `CROP_LOSS` quantities. The innovation uses aggregated detailed loss quantities for its alert calculations.

### High calculated percentages

Some records produce loss percentages above 100%. These results indicate a need for further data validation and interpretation.

### Historical data

The source dataset represents Season B 2023/2024 survey information. The alert system analyses recorded historical data and does not monitor live farm conditions.

### Security coverage

The implemented restricted-day triggers protect two operational tables. Extending equivalent protection to other relevant tables is a possible improvement.

### Dashboard integration

A live external dashboard connection remains future work. The database alert-generation logic is implemented independently in Oracle.

## 15. Future Improvements

Potential future improvements include:

- Improving validation of production, utilisation and loss quantities.
- Investigating records with loss percentages above 100%.
- Extending security and auditing coverage where required.
- Developing a connected dashboard using Power BI, Excel Power Query or Oracle APEX.
- Introducing additional configurable alert criteria.
- Incorporating newer agricultural datasets when available.
- Improving reporting and decision-support capabilities.

## 16. Repository Structure

The repository is organised by project phase:

```text
ntwari_29378_agriMonitor/
│
├── phase0_research_proposal/
├── phase1_business_modeling/
├── phase2_data_design/
├── phase3_pdb_creation/
├── phase4_tables_data_loading/
├── phase5_plsql_development/
├── phase6_triggers_auditing/
└── phase7_final_documentation/
    ├── docs/
    │   ├── pipeline/
    │   └── presentation/
    └── innovation/
        ├── readme.md
        ├── source files/
        └── screenshots/
```

Each phase contains its relevant scripts, documentation, reports and evidence.

## 17. References

National Institute of Statistics of Rwanda. (2026). *Season B: Crop Production* [Dataset]. Rwanda Data Sharing Platform. https://data.gov.rw/datasets/eb96d559-71aa-430e-b00c-09da8fbeaf1a

Benimana, G. U., Ritho, C., & Irungu, P. (2021). Assessment of factors affecting the decision of smallholder farmers to use alternative maize storage technologies in Gatsibo District-Rwanda. Heliyon, 7(10), e08235. https://doi.org/10.1016/j.heliyon.2021.e08235

Benimana, G. U., Ritho, C., & Irungu, P. (2023). Impact of adopting maize hermetic storage technologies on smallholder farmers' income in Gatsibo District, Rwanda. Heliyon, 9(3), e14592. https://doi.org/10.1016/j.heliyon.2023.e14592

Ministry of Agriculture and Animal Resources. (2025). Annual report 2024–2025. Government of Rwanda. https://www.minagri.gov.rw/fileadmin/user_upload/Minagri/Publications/Annual_Reports/Annual_report_2024-2025_Final.pdf


---


[View the GitHub repository](https://github.com/ntwarichrisdavid730-a11y/ntwari_29378_agriMonitor)
