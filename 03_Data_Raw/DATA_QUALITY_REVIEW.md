# Data Quality Review — Initial Source Data

**Project:** SME Business Performance, Profitability and Growth Analysis  
**Review date:** 23 November 2026  
**Data status:** Synthetic source data — pre-cleaning profile

## 1. Purpose
This review records the initial checks performed on the six raw synthetic CSV files before cleaning and analysis. The raw files are retained unchanged in this folder.

## 2. Final check results
| Check | Result | Status |
|---|---:|---|
| Products records | 4 | PASS |
| Customers records | 30 | PASS |
| Sales lines | 2,500 | PASS |
| Duplicate ProductID | 0 | PASS |
| Duplicate CustomerID | 0 | PASS |
| Duplicate SalesLineID | 0 | PASS |
| Sales product/customer foreign-key exceptions | 0 | PASS |
| Missing required Sales field cells | 0 | PASS |
| Non-positive sales quantities | 0 | PASS |
| Non-positive selling prices or unit costs | 0 | PASS |
| Invalid sales discounts | 0 | PASS |
| Production rejection exceptions | 0 | PASS |
| Inventory arithmetic / blank UnitsSold exceptions | 0 | PASS |
| Monthly inventory units sold vs sales ledger mismatches | 0 | PASS |

The detailed machine-readable results are in DATA_QUALITY_PROFILE.csv.

## 3. Issue detected and correction
The first detailed profile identified that the generated Inventory table had blank UnitsSold values. Investigation traced this to an incorrect variable reference in the PowerShell generator's monthly product lookup. The generator was corrected and rerun. The final profile now confirms:
- Inventory UnitsSold is populated.
- Inventory roll-forward arithmetic reconciles.
- Monthly inventory UnitsSold matches sales quantity by product and month.
- The six tables retain the intended row counts.

This correction is documented so the dataset generation process is transparent.

## 4. Checks still required during cleaning
- Confirm every table's full set of required fields has no unexpected blanks.
- Convert date fields to true date types and monetary/quantity fields to appropriate numeric types.
- Check all primary keys and relationships again after import into Excel / Power BI.
- Review outliers and unusual values rather than deleting them automatically.
- Confirm all dates fall within the agreed period.
- Verify category labels and spelling consistency.
- Retain raw files and record every transformation.

## 5. Important distinction
A PASS result means the tested rule passed; it does not prove that illustrative values are realistic or that the fictional company represents a real business. These remain synthetic portfolio data.
