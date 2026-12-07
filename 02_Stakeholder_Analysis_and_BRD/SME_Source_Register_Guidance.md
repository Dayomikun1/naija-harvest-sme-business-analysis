# Source Register and Data Provenance

**Project:** SME Business Performance, Profitability and Growth Analysis  
**Prepared:** 23 November 2026  
**Version:** 1.0

## Why this register exists
The source register records where every dataset comes from, who owns or publishes it, the period and geography it covers, why it is being used, and its limitations. It helps readers distinguish fictional company records from external public evidence.

## The key methodological decision
For the core company analysis, use the six synthetic CSV files as the primary dataset. Do not merge public external-context datasets into the fictional company's transaction records.

Public sources are optional context only:
- World Bank Nigeria Enterprise Surveys 2014/15: historical enterprise survey evidence.
- Nigeria High Frequency Crowdsourced Food Prices 2024-25: crowdsourced food-price observations; check metadata and coverage.
- FAOSTAT: commodity/agriculture indicators; choose a specific indicator and year before using it.

If public data is used, analyse it separately, cite its publisher and describe its period, geography, definition and limitations. Do not use it to imply that the fictional company paid or charged those prices.

## Core synthetic data files
1. Products_Synthetic.csv — 4 products.
2. Customers_Synthetic.csv — 30 fictional customer accounts.
3. Sales_Synthetic.csv — 2,500 sales lines, 2024-2025.
4. Production_Synthetic.csv — 96 monthly product records.
5. Inventory_Synthetic.csv — 96 monthly product records.
6. Expenses_Synthetic.csv — 240 monthly expense-category records.

## Data handling rules
- Preserve untouched source CSVs in 03_Data_Raw.
- Do not overwrite raw source files during cleaning.
- Save transformed outputs in 04_Data_Cleaned with clear versioned names.
- Maintain a cleaning log describing each change, reason, row count affected and validation performed.
- Keep synthetic and public datasets separate.
- Record the date downloaded/accessed and the exact indicator or extract if an external source is used.

## Data dictionary review checklist
- Every CSV header should have a matching table and field entry in SME_Data_Dictionary.xlsx.
- Confirm data type and unit (especially dates, quantities and NGN amounts).
- Confirm primary keys and foreign-key relationships.
- Confirm table grain and date coverage.
- Document any assumptions and known limitations.
- Check that business calculations are defined consistently in the BRD.

## Important distinction
A source register documents provenance; a data dictionary documents the meaning and structure of fields. Both are needed, and neither proves that synthetic values are real.
