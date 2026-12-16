**Project:** AgriMonitor Rwanda  
**Course:** INSY 8311 – Database Development with PL/SQL 
**Names:** NTWARI Chris David 
**ID:** 29378



# Dataset Card – AgriMonitor Rwanda

## 1. Dataset Identification

| Item | Description |
|---|---|
| Dataset name | Season B: Crop Production |
| Source | National Institute of Statistics of Rwanda (NISR) |
| Platform | Rwanda Data Sharing Platform |
| File name | `sas_2024_seasonB_production.csv` |
| Format | CSV |
| Survey period | March–June 2024 |
| Agricultural season | Season B 2023/2024 |
| Number of records | 35,584 |
| Number of columns | 98 |
| Geographic coverage | 5 provinces and 30 districts in Rwanda |

## 2. Source and Licence

The dataset was obtained from the National Institute of Statistics of Rwanda (NISR) Data Sharing Platform.

Source link: https://data.gov.rw/datasets/eb96d559-71aa-430e-b00c-09da8fbeaf1a

The dataset is provided under the platform's data usage terms, which permit use, sharing and adaptation with appropriate attribution. Users must not imply that NISR endorses their project.

Attribution:

National Institute of Statistics of Rwanda. (2026). *Season B: Crop Production* [Dataset]. Data Sharing Platform. Retrieved November 13, 2026.

## 3. What One Record Represents

One record represents an agricultural production observation associated with a surveyed plot. The dataset contains information about crop production, plot characteristics, harvest utilisation and post-harvest losses.

## 4. Main Information Available

The dataset contains information relating to:

- Geographic location, including province and district.
- Crop names and crop categories.
- Plot area and harvested quantities.
- Harvest utilisation, including sold, consumed and stored quantities.
- Total post-harvest losses.
- Different causes of post-harvest losses, including harvesting, transportation, storage, pests and animals.

## 5. Initial Data Quality Assessment

The initial inspection produced the following results:

| Quality measure | Result |
|---|---:|
| Total records | 35,584 |
| Total columns | 98 |
| Exact duplicate rows | 0 |
| Missing cells | 866,751 |
| Overall missing-cell percentage | 24.85% |

### Initial observations

1. The dataset contains missing values in several columns.
2. Some missing values may be related to survey questions that do not apply to every observation.
3. The dataset contains farmer identifiers and demographic information.
4. The CSV export does not contain farmer names or telephone numbers.
5. The dataset contains different crop names and categories that will need consistency checks.
6. Quantity units and relationships between production, utilisation and losses require further validation.

No data cleaning or modification has been performed on the original raw file.

## 6. Privacy and Data Protection

The original dataset contains farmer identifiers and demographic fields. These fields will be reviewed before the data is used in the project database.

Unnecessary identifiers and personal information will not be included in the public analytical database. Any data shared publicly must comply with the assignment's anonymisation requirement.

## 7. Intended Use

The dataset will be used to develop AgriMonitor Rwanda, an Oracle database system for organising and analysing crop production, harvest utilisation and post-harvest loss information.

The system will support:
- Analysis of crop production by district and crop category.
- Examination of harvest utilisation patterns.
- Analysis of post-harvest losses and their causes.
- Identification of records meeting configured high-loss criteria.

## 8. Limitations

The dataset contains historical agricultural survey information for Season B 2023/2024. It does not represent live farm conditions or real-time agricultural monitoring.

Missing values, measurement units and variable definitions must be investigated before calculating final indicators.

## 9. Detailed Initial Data Quality Findings

An initial programmatic assessment was conducted on the original CSV file.

| Quality check | Result |
|---|---:|
| Total records | 35,584 |
| Total columns | 98 |
| Total cells | 3,487,232 |
| Missing cells | 866,751 |
| Missing-cell percentage | 24.85% |
| Exact duplicate rows | 0 |
| Unique record IDs | 35,584 |
| Provinces represented | 5 |
| Districts represented | 30 |
| Crop names represented | 78 |
| Crop categories represented | 21 |

### Issues identified

1. The `s2q47` field contains 108 negative values, although it represents crop production lost during storage.
2. Twenty-one crop-name entries contain trailing spaces.
3. Several survey fields have high missing-value counts, particularly fields for optional specifications and agricultural practices.
4. Missing values require investigation to distinguish unanswered questions from fields that do not apply to a particular observation.

### Initial conclusion

The dataset has a consistent record count and no exact duplicate rows. However, missing values, negative storage-loss quantities and inconsistent text formatting require further investigation.

The original raw dataset has not been modified. These findings will guide the data-cleaning and validation activities in Phase IV.


---

