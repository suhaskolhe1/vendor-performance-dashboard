# Vendor Performance Dashboard

An end-to-end vendor performance analytics project using Microsoft Excel,
SQLite and Tableau Public to analyze historical supply chain data,
monitor delivery performance and identify vendor-level insights.

## Dashboard

[View Interactive Tableau Dashboard](https://public.tableau.com/app/profile/suhas.kolhe/viz/Vendor_Performance_Dashboard_twbx/VendorPerformanceDashboard)

![Dashboard Preview](documentation/dashboard_preview.png)

## Business Objective

- Monitor vendor delivery performance.
- Identify high-value vendors and delivery exceptions.
- Track annual on-time delivery trends.
- Validate reporting accuracy across multiple analytical tools.
- Enable interactive analysis through dashboard filters.

## Tools Used

- Microsoft Excel
- SQLite (DB Browser for SQLite)
- SQL
- Tableau Public
- GitHub

## Dataset

Public Supply Chain Shipment Pricing Data (SCMS Delivery History Dataset).

- Period: 2006–2015
- Total records: 10,324
- Original columns: 33
- Calculated columns: 5
- Unique vendors: 73
- Distinct shipment references: 7,030

This is an independent portfolio project using public supply chain data,
not actual banking or confidential company data.

## Project Workflow

### 1. Data Cleaning and Validation — Excel

- Checked missing values, duplicate IDs and date validity.
- Validated numerical quantities and line item values.
- Standardized vendor names across 7,466 records.
- Preserved the original dataset and maintained a data quality log.
- Created calculated fields for delivery performance analysis.

### 2. Data Analysis — SQLite

- Imported and validated the cleaned dataset.
- Used aggregate functions, conditional logic and CTEs.
- Independently calculated delivery delays using SQL date functions.
- Analyzed vendor-level performance and annual delivery trends.

### 3. Data Reconciliation

- Compared 12 Excel and SQL metrics.
- Achieved a 100% match across the 12 selected metrics.
- Verified 10,324 delivery delay calculations with zero mismatches.

### 4. Dashboard Development — Tableau

- Created four dynamic KPI cards.
- Built a Top 10 vendors chart using a dynamic set.
- Visualized annual on-time performance.
- Analyzed delivery status distribution.
- Implemented interactive vendor, country, year and product group filters.
- Used context filters for dynamic vendor ranking.

## Key Findings

| Metric | Result |
|---|---:|
| Total Line Items | 10,324 |
| Distinct Shipment References | 7,030 |
| Unique Vendors | 73 |
| Early Deliveries | 2,814 |
| On-Schedule Deliveries | 6,324 |
| Late Deliveries | 1,186 |
| On-Time Delivery Rate | 88.51% |
| Average Late Days (All Records) | 2.45 days |
| Average Delay (Late Only) | 21.37 days |
| Maximum Delivery Delay | 192 days |
| Total Line Item Value | $1,627,584,457 |

## KPI Definitions

| KPI | Definition |
|---|---|
| Shipment References | Count of distinct ASN/DN references |
| Total Vendors | Count of distinct standardized vendor names |
| Delay Days | Actual delivery date minus scheduled delivery date |
| On-Time Rate | Percentage of line items delivered on or before their scheduled date |
| Average Late Days | Average positive delay, treating non-late records as zero |
| Average Delay (Late Only) | Average delay among late delivery records |
| Total Line Item Value | Sum of all line item values |
| Delivery Year | Year extracted from the scheduled delivery date |

## Business Insights

- 88.51% of line items were delivered on or before their scheduled date.
- Late deliveries averaged 21.37 days of delay.
- The maximum recorded delivery delay was 192 days.
- SCMS FROM RDC had the highest total line item value.
- Annual performance and vendor-level analysis help identify areas
  requiring further investigation.

## Project Structure

    vendor-performance-dashboard/
    ├── excel/
    │   └── Vendor_Performance_Analysis.xlsx
    ├── sql/
    │   ├── 01_data_validation.sql
    │   └── 02_vendor_performance.sql
    ├── tableau/
    │   └── Vendor_Performance_Dashboard.twbx
    ├── documentation/
    │   └── dashboard_preview.png
    ├── .gitignore
    └── README.md

## Analytical Limitations

- Delivery performance is measured at the line-item level.
- Distinct shipment references do not necessarily represent unique
  physical shipments.
- Historical performance is not a contractual service-level target.
- The dataset does not establish the root causes of delivery delays.

## Author

Suhas Kolhe
