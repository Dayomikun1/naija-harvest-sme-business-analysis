# Naija Harvest Foods — SME Performance & Turnaround Analysis

An end-to-end business and financial analysis of a fictional Nigerian food manufacturer using synthetic 2024–2025 data.

![Executive overview](07_PowerBI_Dashboard/Screenshots/01_Executive_Overview.png)

## Business question
Why does positive gross profit coexist with persistent operating losses, and what would a turnaround require?

## Key findings
| Metric | 2024–2025 |
|---|---:|
| Net revenue | NGN 234.37m |
| Gross profit | NGN 83.15m |
| Operating expenses | NGN 154.82m |
| Estimated operating loss | NGN 71.67m |
| Operating margin | -30.58% |

Revenue fell 10.16% in 2025, expenses rose 13.90%, and operating losses widened 49.26%. Expense growth explains approximately 71% of the loss deterioration; lower volume explains approximately 93% of the revenue decline.

## Workflow
Six source tables (2,966 records) → Excel cleaning and analysis → SQL Server validation and analysis → Power BI reporting → root cause investigation → recommendations and scenario modelling.

## Explore the project
- [Final business report](09_Recommendations_and_Report/Phase_G_Final_Business_Report.pdf)
- [Management presentation](10_Presentation/Phase_H_Management_Presentation.pdf)
- [Excel analysis](05_Excel_Analysis/SME_Analysis_Master.xlsx)
- [SQL scripts and results](06_SQL_Queries/)
- [Power BI report file](07_PowerBI_Dashboard/NaijaHarvestFoods.pbix)
- [Dashboard screenshots](07_PowerBI_Dashboard/Screenshots/)
- [Root cause analysis](08_Root_Cause_Analysis/02_Root_Cause_Report.md)
- [Financial model](09_Recommendations_and_Report/Phase_F_Turnaround_Model.xlsx)
- [Data dictionary](SME_Data_Dictionary.xlsx)

## Turnaround strategy
Prioritise expense control and repeat-order recovery before expansion. Under illustrative base-case assumptions, annual operating profit reaches NGN 4.38m in 2028; this is not a cash-flow forecast.

![Scenario comparison](09_Recommendations_and_Report/Screenshots/01_Scenario_Comparison.png)

## Reproduce
1. Install SQL Server and SSMS. Run 01_Create_Database.sql and 02_Create_Tables.sql against a fresh database.
2. In 02B_Import_Data.sql replace C:\YourProjectFolder with the absolute path to this repository. Ensure the SQL Server service can read the six CSVs in 01_Data_Import. Run the import, then validation, analysis and view scripts in numeric order.
3. Open the PBIX in Power BI Desktop, update the SQL Server connection to your own instance and refresh. See the build guide and DAX_Measures_Actual.txt for model documentation.
4. Open the Excel financial model and test the editable scenario assumptions.

## Limitations
All data are synthetic, financial results estimated, and 2026–2028 scenarios illustrative. Invoice IDs proxy orders. No balance sheet, cash-flow forecast, valuation or causal proof is provided. The historical Power BI log documents an earlier 2024-only PDF export; verify the current PDF filter scope before relying on it. Use the full-period financial results above for the case study.
