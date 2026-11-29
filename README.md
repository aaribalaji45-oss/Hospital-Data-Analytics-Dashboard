# Hospital Analytics Dashboard | Power BI

## Project Overview
An interactive three-page Power BI dashboard analyzing 10,000 hospital patient records across five departments. The project explores hospital billing revenue, patient volume, visit types, monthly trends and payment methods to support data-driven hospital management decisions.

## Business Objectives
- Monitor hospital revenue and patient volume.
- Compare department performance and revenue per patient.
- Analyze monthly trends and payment methods.
- Explore results using interactive filters.

## Tools & Technologies
- Microsoft Excel / CSV
- Microsoft Power BI Desktop
- DAX (Data Analysis Expressions)

## Dataset
10,000 records and 8 columns: `patient_id`, `visit_date`, `department`, `age`, `gender`, `visit_type`, `payment_mode`, `billing_amount`.
The report covers January–October 2026. Departments: Cardiology, Emergency, Orthopedics, General Medicine and Pediatrics.

## Project Workflow
Dataset preparation → Power BI import → DAX measures → Data visualization → Interactive slicers → Dashboard validation and export.

## Key Performance Indicators
| Metric | Value |
|---|---:|
| Total patients | 10,000 |
| Total revenue | ₹6,27,44,160 |
| OPD patients | 7,456 |
| IPD patients | 2,544 |
| Average billing amount | ₹6,274.42 |
| Maximum billing amount | ₹54,940 |
| Minimum billing amount | ₹500 |

## Dashboard Previews
### 1. Hospital Overview
Seven KPI cards, department revenue comparison, and date, gender and department slicers.

![Hospital Overview](Dashboard_Overview.png)

### 2. Monthly Revenue and Payment Analysis
Monthly revenue line chart, monthly patient distribution and payment-mode distribution. The exported preview shows an active filter selection and does not represent the full dataset.

![Monthly Analysis](Monthly_Analysis.png)

### 3. Department Performance
Department-wise patient counts and revenue per patient.

![Department Analysis](Department_Analysis.png)

## Key Insights
- Cardiology generated the highest total revenue (₹1.54 crore approximately).
- General Medicine served the most patients (3,432).
- Cardiology recorded the highest revenue per patient (₹17,444 approximately).
- OPD accounted for 74.56% of patients, compared with 25.44% for IPD.
- Pediatrics generated the lowest total revenue (₹70.92 lakh approximately).

## Business Recommendations
- Review staffing and capacity in high-volume departments such as General Medicine.
- Investigate the drivers of higher billing in Cardiology and Orthopedics.
- Monitor monthly patient demand and payment patterns for operational planning.
- Combine billing data with cost and clinical outcome data before drawing conclusions about profitability or quality of care.

## Project Files
- `Hospital_Analytics.pbix` — interactive Power BI report (if provided).
- `Hospital_Analytics.pdf` — static dashboard report.
- `Hospital_Data.csv` — source dataset (if authorized for sharing).
- Three PNG dashboard previews.

## How to Use
Open the PBIX file in Power BI Desktop, if available. Use the report slicers to explore department, gender and date filters. Alternatively, view the PDF and dashboard previews in this repository.

## Conclusion
This project demonstrates KPI development, DAX-based analysis, interactive dashboard design and business insight generation using hospital billing and patient data. Revenue figures represent recorded billing amounts, not verified collections or profit.
