# AgriMonitor Rwanda — Phase V
## PL/SQL Development Design 

**Student** | NTWARI Chris David | 
**Student ID** | 29378 |
**Course:** INSY 8311 – Database Development with PL/SQL  
**Academic Year:** 2026–2027, Semester I  
**Student ID:** 29378  
**Group:** Monday (Group I)

## 1. Business Problems Solved by Procedures and Functions

The PL/SQL components will implement business operations for crop production, utilisation and post-harvest loss monitoring.

### Planned procedures

1. `PRC_UPDATE_CROP_PRODUCTION` — updates a farmer's crop production record and returns the previous production value.
2. `PRC_RECORD_CROP_LOSS` — records crop losses at a specified loss stage and returns the updated total loss.
3. `PRC_UPDATE_CROP_UTILISATION` — records or updates the quantity allocated to a crop utilisation category.

These operations belong in the database because they directly modify related records and must enforce database integrity.

### Planned functions

1. `FN_TOTAL_CROP_LOSS` — calculates the total recorded loss for a farmer's crop.
2. `FN_LOSS_PERCENTAGE` — calculates crop loss as a percentage of total harvest.
3. `FN_CROP_NAME` — retrieves the crop name associated with a farmer's crop record.

Functions will support reporting queries and other database operations.

## 2. Adapting to Column Changes

The implementation will use `%TYPE` to anchor variables and parameters to existing database column definitions. `%ROWTYPE` will be used where appropriate for complete table records.

This reduces dependency on manually repeated data types and sizes when the database structure changes.

## 3. Handling Values That May Change

The implementation will use existing reference tables instead of hardcoding changeable business values.

Examples include:

- `CROP` and `CROP_CATEGORY` for crop information.
- `LOSS_STAGE` for post-harvest loss stages.
- `USE_TYPE` for crop utilisation categories.
- `MEASURE_UNIT` for measurement units.
- `PERIOD_WINDOW` for agricultural periods.

## 4. Oracle Errors and User-Friendly Messages

Every procedure and function will include exception handling.

Expected errors include:

- `NO_DATA_FOUND` — requested record does not exist.
- `TOO_MANY_ROWS` — a lookup returns multiple records unexpectedly.
- `DUP_VAL_ON_INDEX` — a duplicate key or unique value is supplied.
- `VALUE_ERROR` — an invalid value or conversion occurs.
- `ZERO_DIVIDE` — a calculation attempts division by zero.
- User-defined exceptions — invalid business inputs or operations.

Errors will be translated into understandable messages using `RAISE_APPLICATION_ERROR` where appropriate.

## 5. Transaction Management

Transaction control will normally remain with the calling program or test script rather than being committed automatically inside individual procedures.

This allows related operations to be committed together or rolled back if an operation fails.

`COMMIT`, `ROLLBACK` and `SAVEPOINT` will be demonstrated in the transaction tests.

## 6. Window Function Analyses

The project will use window functions to answer these business questions:

1. Rank farmers by crop production within their districts.
2. Compare a farmer's crop production with the preceding farmer in the district's production ranking using `LAG`.
3. Calculate cumulative crop production within each district using a running total.
4. Rank crops by total production to identify leading crops.

These analyses can support agricultural production comparisons and reporting.

## 7. Proving Successful Compilation

The implementation will be checked using Oracle's compilation status and error information in `USER_OBJECTS` and `USER_ERRORS`.

The final evidence will show that all required procedures, functions and packages compile successfully without errors.

## 8. Naming Conventions

The following naming conventions will be used consistently:

| Object or item | Naming convention |
|---|---|
| Procedures | `PRC_` |
| Functions | `FN_` |
| Packages | `PKG_` |
| Cursors | `CUR_` |
| Exceptions | `EX_` |
| Parameters | `P_` |
| Local variables | `V_` |
| Constants | `C_` |

Consistent naming makes the code easier to read, test, maintain and understand.


## Phase V Implementation and Testing Results

### 1. Procedures

| Procedure | Purpose | Parameters |
|---|---|---|
| PRC_UPDATE_CROP_PRODUCTION | Updates crop production | IN, OUT |
| PRC_RECORD_CROP_LOSS | Records crop loss | IN, IN OUT |
| PRC_UPDATE_CROP_UTILISATION | Updates crop utilisation | IN, OUT |
| PRC_BULK_CROP_PROCESSING | Calculates crop loss using an explicit cursor and BULK COLLECT | IN, OUT, OUT |

### 2. Functions

| Function | Purpose |
|---|---|
| FN_TOTAL_CROP_LOSS | Calculates total crop loss |
| FN_LOSS_PERCENTAGE | Calculates crop loss percentage |
| FN_CROP_NAME | Retrieves a crop name |

### 3. Package

`PKG_CROP_MONITOR` groups the three crop-monitoring procedures and three functions. Its private helper, `PRV_VALIDATE_QUANTITY`, validates quantities and is declared only in the package body.

### 4. Window Functions

Four analytical queries were implemented:

1. RANK(): ranks farmers by production within districts.
2. LAG(): compares a farmer's production with the preceding farmer.
3. SUM() OVER(): calculates cumulative production within districts.
4. RANK(): ranks crops by total production.

### 5. Exception Handling

The procedures and functions include exception handling for invalid values, missing records and other runtime errors. User-defined errors are raised using `RAISE_APPLICATION_ERROR`.

### 6. Transaction Management

The procedure normal-input tests use SAVEPOINT and ROLLBACK to protect existing records.

The transaction test demonstrated:
- Original production: 149 kg
- Temporary production: 250 kg
- Production after ROLLBACK: 149 kg
- COMMIT completed successfully.

### 7. Compilation Results

All nine PL/SQL objects were confirmed VALID:
- Four procedures
- Three functions
- Package specification
- Package body

The USER_ERRORS query returned no compilation errors.

### 8. Testing Results

| Test category | Result |
|---|---|
| Function normal-input tests | Passed |
| Function invalid-input tests | Passed |
| Function edge-case tests | Passed |
| Procedure normal-input tests | Passed |
| Procedure invalid-input tests | Passed |
| Procedure edge-case tests | Executed; rollback confirmed |
| Transaction rollback test | Passed |
| Compilation verification | Passed |
| Private package helper verification | Passed |
| Explicit cursor and BULK COLLECT test | Passed — expected and calculated loss both 320 kg; 7 records processed |


---

