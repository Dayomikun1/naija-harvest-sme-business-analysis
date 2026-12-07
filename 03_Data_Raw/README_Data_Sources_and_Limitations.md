# SME Business Performance — Synthetic Dataset Notes

## Case-study context
Naija Harvest Foods Ltd. is a fictional Nigerian food-processing SME created solely for this educational portfolio project. All company names, customers, transactions, prices, costs, production records, inventory balances and expenses are synthetic.

## Dataset files
| File | Grain | Records |
|---|---|---:|
| Products_Synthetic.csv | One row per product | 4 |
| Customers_Synthetic.csv | One row per customer account | 30 |
| Sales_Synthetic.csv | One row per sales line | 2,500 |
| Production_Synthetic.csv | One row per product per month | 96 |
| Inventory_Synthetic.csv | One row per product per month | 96 |
| Expenses_Synthetic.csv | One row per expense category per month | 240 |

## Period and geography
- Sales period: 1 January 2024 to 31 December 2025.
- Production, inventory and expenses: monthly, January 2024 to December 2025.
- Customer locations: multiple Nigerian states and the Federal Capital Territory.
- Currency: illustrative Nigerian naira (NGN).

## Table relationships
- Products.ProductID joins to Sales.ProductID, Production.ProductID and Inventory.ProductID.
- Customers.CustomerID joins to Sales.CustomerID.
- Sales is a transaction-level table; the other operating tables are monthly or master-data tables.
- A calendar dimension should be created in Power BI for time-based reporting.

## Important calculations
- Sales revenue = QuantitySold × UnitSellingPrice_NGN − DiscountAmount_NGN.
- Cost of goods sold = QuantitySold × UnitCostAtSale_NGN.
- Gross profit = Sales revenue − Cost of goods sold.
- Production receipts = UnitsProduced − UnitsRejected.
- Closing finished-goods stock = OpeningStock + ProductionReceipts − UnitsSold − StockWriteOffs.

## Design and limitations
- The company and all internal records are fictional and synthetic.
- UnitCostAtSale_NGN is an illustrative cost assumption, not a verified accounting cost.
- Inventory represents finished goods only; raw materials and work-in-progress are excluded.
- Operating expenses are kept separate from unit product costs to avoid double-counting.
- No public dataset is merged into the synthetic company records. External datasets, if used, will be analysed and cited separately for context.
- The sales generator currently assigns a unique invoice ID to each sales line. This is acceptable for the current analysis but does not model multi-product invoices.
- Do not describe the outputs as audited, actual, or representative of all Nigerian SMEs.

## Reproducibility
The PowerShell generator script is saved in this folder as generate_synthetic_data.ps1. It can regenerate the CSV files on the Windows computer.
