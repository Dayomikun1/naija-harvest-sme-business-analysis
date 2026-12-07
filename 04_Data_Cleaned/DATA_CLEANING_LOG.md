# Data Cleaning and Validation Log

**Project:** SME Business Performance, Profitability and Growth Analysis  
**Case-study business:** Naija Harvest Foods Ltd. (fictional)  
**Review / log date:** 23 November 2026  
**Data period:** January 2024–December 2025  
**Currency:** Illustrative Nigerian naira (NGN)  
**Data status:** Synthetic portfolio dataset; not actual company records.

## 1. Purpose and approach

This log records the data preparation and quality-control work completed before analysis. The six source CSV files in `03_Data_Raw` were retained as the raw-data copies. The final source-data profile was reviewed, and the relevant data was brought into the Excel analysis master workbook for cross-table checks.

The final quality profile reports that all 14 recorded validation checks passed. Because the final generated dataset passed those checks, no additional corrective edits to the final CSV records were required as part of this cleaning review. Validation is recorded separately from transformation: a check passing does not mean that the underlying values were changed.

## 2. Dataset inventory and cleaning outcome

| Dataset / table | Grain and expected rows | Preparation and checks recorded | Outcome |
|---|---|---|---|
| Products | One row per product; 4 rows | Reviewed the product master and product identifiers. Product names observed: Garri, Cassava Flour, Plantain Flour and Maize Flour. Duplicate ProductID check passed. | No corrective data edits required. |
| Customers | One row per customer account; 30 rows | Customer master row count and duplicate CustomerID check passed. Sales customer references were included in the foreign-key validation. | No corrective data edits required. |
| Sales | One row per sales line; 2,500 rows | Sales row count, unique SalesLineID, product/customer references, required core sales fields, positive quantities, positive selling prices and unit costs, and discount validity were checked. InvoiceDate was confirmed to be recognised by Excel as a date during the workbook review. | All recorded sales checks passed; no corrective edits required. |
| Production | One row per product per month; 96 rows | Production row count and rejection rule were checked; rejected units must not exceed units produced. | All recorded production checks passed; no corrective edits required. |
| Inventory | One row per product per month; 96 rows | Inventory row count, populated UnitsSold, inventory roll-forward arithmetic and monthly UnitsSold reconciliation to the sales ledger by product were checked. Month was confirmed to be recognised by Excel as a date during the workbook review. | All recorded inventory checks passed; no corrective edits required to the final generated records. |
| Expenses | One row per expense category per month; 240 rows | Expected monthly-category record count was confirmed in the dataset inventory. No separate detailed expense-field validation result is included in the 14-check profile. | Retained for analysis; do not interpret the overall PASS profile as proof that every possible expense-field check has been performed. |

## 3. Recorded validation results

The final machine-readable results are in `03_Data_Raw/DATA_QUALITY_PROFILE.csv`; the narrative review is in `03_Data_Raw/DATA_QUALITY_REVIEW.md`.

| Validation check | Observed result | Status |
|---|---:|---|
| Products record count | 4 | PASS |
| Customers record count | 30 | PASS |
| Sales record count | 2,500 | PASS |
| Duplicate ProductID | 0 | PASS |
| Duplicate CustomerID | 0 | PASS |
| Duplicate SalesLineID | 0 | PASS |
| Sales product/customer foreign-key exceptions | 0 | PASS |
| Missing required Sales field cells (core fields tested) | 0 | PASS |
| Non-positive sales quantities | 0 | PASS |
| Non-positive selling prices or unit costs | 0 | PASS |
| Invalid sales discounts | 0 | PASS |
| Production rejection exceptions | 0 | PASS |
| Inventory arithmetic or blank UnitsSold exceptions | 0 | PASS |
| Monthly inventory UnitsSold versus sales-ledger mismatches | 0 | PASS |

**Overall recorded result: 14 of 14 detailed checks passed** after the source-generation correction described below.

## 4. Issue identified during dataset generation and resolution

An initial data-quality profile found blank `Inventory.UnitsSold` values. Investigation traced the issue to an incorrect product-lookup variable in the PowerShell synthetic-data generator.

**Resolution:** The generator was corrected and the six synthetic CSV datasets were regenerated. The final profile then showed:
- no blank `Inventory.UnitsSold` values in the tested inventory records;
- no inventory roll-forward arithmetic exceptions;
- no monthly inventory-to-sales quantity mismatches; and
- the expected record counts for the six datasets.

This was a correction to the synthetic-data generation process before the final raw CSV set was used for analysis. It was not a change to real company records. The original issue and correction are retained in the audit trail in `03_Data_Raw/DATA_QUALITY_REVIEW.md` and the generator script.

## 5. Excel workbook reconciliation

The Sales and Inventory tables were checked in the Excel analysis master workbook. The relevant fields are:
- Sales table: `tblSales`, with `ProductID`, `QuantitySold` and `InvoiceDate`;
- Inventory table: `tblInventory`, with `ProductID`, `Month` and `UnitsSold`.

The monthly reconciliation logic sums sales quantity for the same product where InvoiceDate falls on or after the inventory month and before the next month. The month field in the Inventory table is named `Month` (not `InventoryMonth`).

The direct product-level and month-specific SUMIFS tests returned positive quantities, confirming that the Sales table, quantity field, product matching and date criteria could return matching records. The final source-data profile independently records zero monthly inventory-to-sales mismatches across the product-month records.

## 6. Cleaning decisions and items not changed

- Raw files in `03_Data_Raw` were retained; they should not be overwritten by analysis work.
- No rows were deleted from the final synthetic datasets as part of this review.
- No outliers were removed merely because values appeared unusual.
- No missing values were filled with invented values during this review.
- No monetary values, quantities, product IDs or customer IDs were manually altered in the final generated records.
- The generator correction is documented as a source-generation fix, not a manual cleaning adjustment.
- The product reference selling price is not a substitute for the actual transaction-level `UnitSellingPrice_NGN` in Sales.
- `UnitCostAtSale_NGN` is an illustrative assumption, not verified accounting COGS.
- Operating expenses remain separate from unit product costs to avoid double-counting.

## 7. Limitations and further checks before final reporting

The 14 PASS results cover the specific rules listed in the quality profile. They do not establish that every field in every table has been checked for every possible issue. Before final reporting, continue to:
- inspect all fields for unexpected blanks, invalid categories and inconsistent labels;
- confirm numeric data types for all quantity and monetary fields in the analysis workbook;
- review date coverage and unusual values across all six tables;
- recheck table relationships after loading into Power BI; and
- document any further transformation or correction here, including the number of rows affected and the validation performed.

The business, customers, transactions, prices, costs, production, inventory and expenses are fictional synthetic data. The results must not be described as audited, actual, or representative of all Nigerian SMEs. Public datasets, if used, must be documented separately and must not be merged into the fictional company records without a clearly stated methodology.

## 8. File references

- Raw source files and generator: `03_Data_Raw`
- Initial and final data-quality review: `03_Data_Raw/DATA_QUALITY_REVIEW.md`
- Detailed check results: `03_Data_Raw/DATA_QUALITY_PROFILE.csv`
- Data-cleaning log: `04_Data_Cleaned/DATA_CLEANING_LOG.md`
- Excel analysis master workbook: `05_Excel_Analysis/SME_Analysis_Master.xlsx`

---

**Prepared for:** Portfolio project documentation  
**Prepared on:** 23 November 2026
