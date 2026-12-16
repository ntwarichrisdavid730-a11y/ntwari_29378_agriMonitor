# SMART POST-HARVEST LOSS ALERT SYSTEM
### AgriMonitor Rwanda — Phase VII Innovation

**Student:** NTWARI CHRIS DAVID  
**Student ID:** 29378  
**Group:** Monday (Group I)  
**Course:** INSY 8311 — Database Development with PL/SQL  
**Database:** AgriMonitor Rwanda Oracle PDB

---

## 1. Innovation Overview

The Smart Post-Harvest Loss Alert System is a database-driven monitoring solution developed to identify agricultural production records with unusually high post-harvest losses.

The system analyses recorded crop production and detailed post-harvest loss data stored in the AgriMonitor Rwanda Oracle database. It calculates loss percentages, compares them against configurable thresholds and automatically generates alerts for qualifying production records.

The solution uses Oracle PL/SQL to implement its business logic and Oracle DBMS_SCHEDULER to automate periodic alert generation.

The innovation is designed to support agricultural monitoring by making significant recorded post-harvest losses easier to identify and investigate.

## 2. Problem Statement

Post-harvest losses reduce the quantity of agricultural produce available for consumption, sale and storage. When loss information is stored across database records, identifying production records with unusually high losses can require repeated manual queries.

This makes monitoring less efficient and can delay the identification of records that require attention.

The proposed solution addresses this problem by:

- Automatically calculating recorded loss percentages.
- Comparing loss percentages with configurable thresholds.
- Generating database alerts for qualifying records.
- Preventing duplicate alerts for unchanged records and thresholds.
- Scheduling periodic execution without requiring manual intervention.

## 3. Objectives

The innovation has the following objectives:

1. Analyse recorded crop production and post-harvest loss data.
2. Calculate loss percentages for individual production records.
3. Apply configurable loss thresholds.
4. Automatically store qualifying alerts in the database.
5. Prevent duplicate alerts for the same production record and threshold.
6. Automate alert generation through DBMS_SCHEDULER.
7. Provide a foundation for a dashboard that supports agricultural monitoring and decision-making.

## 4. Technology and Tools

| Technology | Purpose |
|---|---|
| Oracle Database | Stores production, loss, threshold and alert data |
| PL/SQL | Implements alert calculation and generation |
| SQL Developer | Database development, execution and testing |
| DBMS_SCHEDULER | Automates periodic execution |
| Power BI | Planned dashboard and data presentation tool |

Power BI connectivity is subject to successful Oracle database connectivity. Excel Power Query or Oracle APEX are alternative presentation options if the connection cannot be established.

## 5. Database Architecture

The innovation uses the existing AgriMonitor Rwanda production and loss tables together with two newly created alert tables.

### 5.1 Existing data sources

**FARMER_CROP**

Provides production information, including:
- FARMER_CROP_ID
- TOTAL_HARVEST_KG
- REPORTED_TOTAL_LOSS_KG

**CROP_LOSS**

Provides detailed post-harvest loss information, including:
- FARMER_CROP_ID
- LOSS_STAGE_ID
- QTY_KG

The relationship between these tables allows detailed loss quantities to be aggregated for each production record.

### 5.2 New innovation tables

**ALERT_THRESHOLD**

Stores configurable alert thresholds.

Implemented fields:
- THRESHOLD_ID
- MAX_LOSS_PERCENT
- IS_ACTIVE
- CREATED_AT

The initial active threshold is 20%.

**LOSS_ALERT**

Stores generated post-harvest loss alerts.

Implemented fields:
- ALERT_ID
- FARMER_CROP_ID
- THRESHOLD_ID
- LOSS_PERCENT
- ALERT_DATE
- ALERT_MESSAGE

A unique constraint on FARMER_CROP_ID and THRESHOLD_ID prevents duplicate alerts for the same production record and threshold.

### 5.3 Main PL/SQL component

**SP_GENERATE_LOSS_ALERTS**

This stored procedure:
1. Retrieves the active threshold.
2. Aggregates detailed loss quantities by FARMER_CROP_ID.
3. Calculates the loss percentage.
4. Identifies records meeting or exceeding the threshold.
5. Excludes records that already have an alert for that threshold.
6. Inserts qualifying alerts into LOSS_ALERT.

### 5.4 Automation component

**JOB_GENERATE_LOSS_ALERTS**

An Oracle Scheduler job executes SP_GENERATE_LOSS_ALERTS automatically every hour.

The job is enabled in the database and its scheduled state has been verified.

## 6. Business Logic and Calculation

The system calculates loss percentage using:

**Loss Percentage = (Recorded Post-Harvest Loss ÷ Total Harvest) × 100**

Where:

- Recorded Post-Harvest Loss is the sum of CROP_LOSS.QTY_KG for a production record.
- Total Harvest is obtained from FARMER_CROP.TOTAL_HARVEST_KG.

A production record qualifies for an alert when:

**Loss Percentage ≥ Active Threshold**

The initial threshold is 20%.

The threshold is configurable through ALERT_THRESHOLD, allowing the monitoring criterion to be adjusted without rewriting the procedure.

## 7. Implementation and Testing Results

The innovation was implemented and tested against the existing AgriMonitor Rwanda dataset.

| Test or indicator | Result |
|---|---:|
| FARMER_CROP records | 9,732 |
| CROP_LOSS records | 33,333 |
| Records with valid loss percentages | 32,527 |
| Average recorded loss percentage | 10.16% |
| Highest recorded loss percentage | 12,000% |
| Active alert threshold | 20% |
| Alerts generated | 2,711 |
| Duplicate prevention | Successful |
| Stored procedure compilation | VALID |
| Scheduler status | ENABLED / SCHEDULED |

The second execution of the alert-generation procedure did not generate additional alerts, confirming that duplicate prevention worked for the tested records and threshold.

## 8. Data Quality and Interpretation

During implementation, a discrepancy was identified between FARMER_CROP.REPORTED_TOTAL_LOSS_KG and the aggregated quantities recorded in CROP_LOSS.QTY_KG.

For example, some production records had different reported and detailed loss quantities.

To maintain a consistent calculation, the innovation uses the detailed CROP_LOSS records as its loss source.

Some calculated loss percentages exceed 100%. This means recorded loss quantities exceed the corresponding total harvest quantities. Such records should be investigated as potential data-quality issues.

The generated alerts identify records meeting the configured calculation rule; they do not independently establish that every unusually high value represents an actual agricultural loss.

## 9. Execution Instructions

The SQL implementation files are maintained in the innovation source files directory.

Run the scripts in the following order:

1. `01_create_alert_tables.sql`
2. `02_insert_alert_threshold.sql`
3. `03_check_crop_loss_columns.sql`
4. `04_check_farmer_crop_columns.sql`
5. `05_validate_loss_calculations.sql`
6. `06_analyse_loss_threshold.sql`
7. `07_correct_loss_alert_table.sql`
8. `08_create_sp_generate_loss_alerts.sql`
9. `09_test_loss_alert_generation.sql`
10. `10_test_duplicate_alert_prevention.sql`
11. `11_verify_innovation_objects.sql`
12. `12_create_loss_alert_scheduler.sql`
13. `13_verify_loss_alert_scheduler.sql`

**Important:** The scripts that inspect columns and analyse data are diagnostic scripts. Scripts 1, 2, 7, 8 and 12 create or modify database objects or data. Script 7 drops and recreates LOSS_ALERT, so it must not be rerun after alerts have been generated unless the alert data is intentionally being reset.

Execute the scripts in the AgriMonitor Rwanda PDB using an appropriately privileged database account.

## 10. Dashboard and Presentation Plan

The planned dashboard will connect to the AgriMonitor Rwanda Oracle database and present information such as:

- Total agricultural production.
- Recorded post-harvest loss quantities.
- Loss percentages.
- Production and loss comparisons.
- Generated alerts and their corresponding production records.
- Configured alert threshold.

Power BI is the preferred dashboard tool, subject to successful Oracle connectivity.

If direct connectivity is unsuccessful, Excel Power Query or Oracle APEX will be considered as alternatives.

The dashboard is intended to present database-generated results. Business rules and alert calculations remain implemented in Oracle PL/SQL.

## 11. Limitations

- The source dataset contains historical survey records, not live farm monitoring data.
- Alerts therefore identify historical recorded loss patterns rather than real-time farm conditions.
- Some recorded loss quantities do not agree with the reported total loss values.
- Some calculated percentages exceed 100% and require data-quality investigation.
- The initial threshold of 20% is configurable and may require further validation with agricultural stakeholders.
- The dashboard connection and live presentation remain dependent on successful database connectivity.

## 12. Future Improvements

Future development may include:

1. Investigating and correcting inconsistent production and loss records.
2. Reviewing threshold values with agricultural experts.
3. Supporting different thresholds for crop types or loss stages.
4. Adding alert status tracking, such as pending, reviewed and resolved.
5. Developing a connected Power BI or Oracle APEX dashboard.
6. Introducing notifications for newly generated alerts.
7. Extending automated monitoring to additional agricultural indicators.

## 13. Evidence and Supporting Files

Implementation evidence is maintained in:

`innovation/screenshots/`

The screenshots document:
- Successful creation and validation of innovation database objects.
- Generated loss alerts.
- Duplicate alert prevention.
- Scheduler configuration and verification.

The SQL implementation files are maintained in:

`innovation/source files/`

## 14. Conclusion

The Smart Post-Harvest Loss Alert System demonstrates how Oracle PL/SQL and database scheduling can be combined to automate the identification of agricultural production records with significant recorded post-harvest losses.

The implementation successfully created configurable alert storage, generated 2,711 alerts using an initial 20% threshold, tested duplicate prevention and configured an hourly scheduler.

The solution provides a foundation for improved agricultural loss monitoring and future dashboard-based decision support within AgriMonitor Rwanda.