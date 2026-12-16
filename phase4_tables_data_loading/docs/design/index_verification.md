
# Index Justification – AgriMonitor Rwanda

All indexes are stored in the AGRIMON_IDX tablespace created during Phase III.

| No. | Index Name | Indexed Column(s) | Justification |
|---:|---|---|---|
| 1 | IDX_SEG_DISTRICT | SEGMENT.DISTRICT_ID | Speeds up searches and joins between segments and districts. |
| 2 | IDX_SEG_STRATUM | SEGMENT.STRATUM_ID | Speeds up filtering and joining segments by stratum. |
| 3 | IDX_FARMER_TYPE | FARMER.FARMER_TYPE_ID | Improves queries grouping or filtering farmers by farmer type. |
| 4 | IDX_FARMER_RELATION | FARMER.RELATIONSHIP_ID | Speeds up searches involving farmer relationship types. |
| 5 | IDX_PLOT_EROSION | PLOT.EROSION_LEVEL_ID | Improves filtering and reporting of plots by erosion level. |
| 6 | IDX_PP_PRACTICE | PLOT_PRACTICE.PRACTICE_ID | Speeds up searches for plots using a particular practice. |
| 7 | IDX_CROP_CATEGORY | CROP.CATEGORY_ID | Speeds up crop searches and joins by crop category. |
| 8 | IDX_FC_FARMER | FARMER_CROP.FARMER_ID | Speeds up retrieval of crop records belonging to a farmer. |
| 9 | IDX_FC_CROP | FARMER_CROP.CROP_ID | Improves searches and joins of farmer crop records by crop. |
| 10 | IDX_FC_TREND | FARMER_CROP.TREND_ID | Speeds up production trend filtering and reporting. |
| 11 | IDX_FC_MARKET | FARMER_CROP.MARKET_TYPE_ID | Improves searches and reports grouped by market type. |
| 12 | IDX_FC_STORAGE | FARMER_CROP.STORAGE_FACILITY_ID | Speeds up filtering crop records by storage facility. |
| 13 | IDX_FCR_REASON | FARMER_CROP_REASON.REASON_ID | Speeds up searches for crop records associated with a particular reason. |
| 14 | IDX_UTIL_USE_TYPE | CROP_UTILISATION.USE_TYPE_ID | Improves searches and reports by crop utilisation type. |
| 15 | IDX_LOSS_STAGE | CROP_LOSS.LOSS_STAGE_ID | Speeds up crop-loss reporting by loss stage. |
| 16 | IDX_PC_PLOT | PLOT_CROP.PLOT_ID | Speeds up retrieval of crop records associated with a plot. |
| 17 | IDX_PC_FARMER_CROP | PLOT_CROP.FARMER_CROP_ID | Improves joins between plot crop records and farmer crop records. |
| 18 | IDX_PC_SOWING_PERIOD | PLOT_CROP.SOWING_PERIOD_ID | Speeds up filtering plot crop records by sowing period. |
| 19 | IDX_PC_HARVEST_PERIOD | PLOT_CROP.HARVEST_PERIOD_ID | Speeds up filtering plot crop records by harvest period. |
| 20 | IDX_PC_HARVEST_UNIT | PLOT_CROP.HARVEST_UNIT_ID | Improves joins and searches by harvested quantity unit. |
| 21 | IDX_PCS_SEED_TYPE | PLOT_CROP_SEED.SEED_TYPE_ID | Speeds up searches for plot crop seed records by seed type. |
| 22 | IDX_PCS_SEED_SOURCE | PLOT_CROP_SEED.SEED_SOURCE_ID | Improves searches and reports by seed source. |
| 23 | IDX_PCS_UNIT | PLOT_CROP_SEED.UNIT_ID | Speeds up joins and searches by seed measurement unit. |
| 24 | IDX_PROVINCE_NAME | PROVINCE.PROVINCE_NAME | Speeds up province searches by name. |
| 25 | IDX_DISTRICT_NAME | DISTRICT.DISTRICT_NAME | Speeds up district searches by name. |
| 26 | IDX_CROP_NAME | CROP.CROP_NAME | Speeds up crop searches by crop name. |

## Indexing Strategy

Foreign-key indexes improve joins and help Oracle locate referencing rows when parent records are updated or deleted. Additional indexes support commonly searched columns used in reporting and filtering.

All indexes were created in the AGRIMON_IDX tablespace and verified as VALID.
