# Power BI Analysis Log — Phase C
Date: 2026-12-03
Project: Naija Harvest Foods Ltd. (synthetic SME, 2024–2025)
Source: localhost\SQLEXPRESS / NaijaHarvestFoods; six SQL tables, 2,966 rows: Products 4, Customers 30, Sales 2500, Production 96, Inventory 96, Expenses 240.
Model: eight main tables (six source tables, Calendar, _Measures); two internal date tables. Live model metadata confirms 41 measures and nine active single-direction relationships (eight main relationships plus Customers to automatic date table). Main relationships: Products to Sales, Production, Inventory; Customers to Sales; Calendar to Sales, Production, Inventory, Expenses. _Measures disconnected.
Saved PBIX: NaijaHarvestFoods.pbix. Four saved report pages: Executive Overview, Sales and Customers, Operations, Financial Performance. No Validation page in saved page metadata or four-page PDF.

## Validation — live SQL and Power BI queries
| Metric | 2024 | 2025 | Total | Result |
|---|---:|---:|---:|---|
| Revenue | 123456539.69 | 110917757.01 | 234374296.70 | PASS |
| COGS (SQL; GP reconciled) | 79830992.87 | 71397014.77 | 151228007.64 | PASS |
| Gross profit | 43625546.82 | 39520742.24 | 83146289.06 | PASS |
| Expenses | 72379747.79 | 82439120.89 | 154818868.68 | PASS |
| Operating profit | -28754200.97 | -42918378.65 | -71672579.62 | PASS |
| Units sold | 47766 | 43259 | 91025 | PASS |
Power BI model also returned production 94965 and latest closing stock 2269, consistent with prior Excel analysis. Saved report metadata contains explicit product and expense chart interaction exclusions; live click tests not performed.

## Findings
Revenue fell 10.16% in 2025; operating expenses increased 13.90%; operating loss widened by NGN 14.16m. Full-period gross margin 35.48%, operating margin -30.58%. Prior Excel analysis identifies Plantain Flour as largest revenue contributor (NGN 96.59m) and fixed expenses as 65.49% of operating expenses. These are synthetic estimated financial results, not audited accounts; expenses are not allocated to products or customers.

## Export and completion status
Existing PowerBi_Report.pdf has exactly four pages but all are filtered to 2024. Its displayed financial figures reconcile to 2024. Clear Year slicers to All and export again for full-period portfolio report; check both years appear. Add synthetic-source footer if missing. Screenshot capture and live navigation/interaction testing remain pending. DAX_Measures.txt currently documents only 14 formulas; live model contains 41. Phase C financial reconciliation passed; final full-period PDF and visual evidence pending. Original PBIX and PDF preserved.
