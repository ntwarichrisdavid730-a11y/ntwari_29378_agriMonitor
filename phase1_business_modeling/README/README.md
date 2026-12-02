# AgriMonitor Rwanda

**Course:** INSY 8311 – Database Development with PL/SQL
**Student:** NTWARI Chris David (ID: 29378)
**Instructor:** Eric Maniraguha
**Academic Year:** 2026–2027 

AgriMonitor Rwanda is a capstone project that organises historical agricultural production data in an Oracle database, validates it, and uses PL/SQL to calculate production and post-harvest loss indicators and raise high-loss alerts to support agricultural planning.

---

## Phase I – Business Process Modeling

### Selected Business Process

**Agricultural Data Import, Validation and Post-Harvest Loss Monitoring**

The process moves the historical NISR Season B Crop Production dataset (CSV) from its source into an organised Oracle database. The System Administrator imports the file and checks its format and required columns. The Data Officer then reviews and validates the records, correcting or rejecting invalid ones. Valid records are stored in Oracle tables. A PL/SQL processing system calculates production and post-harvest loss indicators and generates high-loss alerts when the configured condition is met. Finally, the Agricultural Analyst / Decision-maker reviews reports and alerts and either takes agricultural planning action or archives the alert.

**Why it matters:** Poorly formatted, incomplete or incorrect records reduce the reliability of analysis. Checking data before storage and applying PL/SQL calculations afterwards gives consistent, trustworthy information for management decisions.

### Actors (Swimlanes)

| # | Actor | Role in the process |
|---|-------|---------------------|
| 1 | NISR / Agricultural Data Source | Provides the Season B Crop Production dataset (CSV) |
| 2 | System Administrator | Imports the file and checks format and required columns |
| 3 | Data Officer | Reviews, validates, corrects or rejects records |
| 4 | Oracle Database | Stores valid records in tables |
| 5 | PL/SQL Processing System | Calculates loss indicators and generates high-loss alerts |
| 6 | Agricultural Analyst / Decision-maker | Reviews reports and alerts; takes planning action or archives the alert |

### Data Activity Markers (used in the diagram)

| Marker | Meaning | Example activities |
|--------|---------|--------------------|
| **C** | Create | Receive and import dataset; store valid records; generate high-loss alerts |
| **R** | Retrieve | Check file format; review and validate records; calculate indicators; review reports and alerts |
| **U** | Update | Correct invalid records; make agricultural planning actions |
| **D** | Delete / Archive | Archive alert |

### Modeling Tool

**diagrams.net (draw.io)**

### Published Diagram Link

🔗 [View the AgriMonitor Rwanda business process diagram (diagrams.net)](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&highlight=0000ff&edit=_blank&layers=1&nav=1&title=business_process_diagram.drawio&dark=auto#Uhttps%3A%2F%2Fdrive.google.com%2Fuc%3Fid%3D1-0CCPAT6sv680ghJLSbyXAK4oLt1fUYa%26export%3Ddownload)

### Supporting Documents

- 📄 [Business process diagram (PDF)](docs/business_process/business_process_diagram.pdf)
- 📄 [Business process explanation (PDF)](docs/business_process/business_process_explanation.pdf)

---

## Repository Structure

```
agrimonitor-rwanda/
│
├── README.md
└── docs/
    └── business_process/
        ├── business_process_diagram.pdf
        └── business_process_explanation.pdf
```

---


