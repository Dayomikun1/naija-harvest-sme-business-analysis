# Power BI build instructions
Connect SQL Server localhost\SQLEXPRESS, database NaijaHarvestFoods, Import mode, Windows authentication. Select Products, Customers, vw_SalesAnalysis, Production, Inventory, Expenses. Rename vw_SalesAnalysis to Sales. Monthly financial view is a separate reconciliation reference; do not join it to fact tables.
Set IDs to text, dates to Date, money to fixed decimal, quantities to whole number.
Create calendar: Calendar = ADDCOLUMNS(CALENDAR(DATE(2024,1,1),DATE(2025,12,31)), "Year",YEAR([Date]),"MonthNo",MONTH([Date]),"MonthName",FORMAT([Date],"MMM"),"YearMonth",FORMAT([Date],"yyyy-MM"))
Mark Calendar as date table. Sort MonthName by MonthNo.
Relationships: Products to Sales, Production, Inventory via ProductID; Customers to Sales via CustomerID; Calendar Date to Sales InvoiceDate and Month in other facts. One-to-many single direction. No fact-to-fact joins.
Create each measure in DAX_Measures.txt separately.
Executive: revenue, GP, GM, operating profit, operating margin cards; monthly revenue and profit lines.
Sales: product revenue/GP bars, customer type/state bars, top customer table.
Operations: produced/accepted, rejection rate, closing stock and write-offs by month/product.
Finance: expense category bars, fixed/variable split, annual comparison, monthly operating margin.
Use year and YearMonth slicers. No product/customer filters on company operating profit; expenses not allocated. Use full month selections for monthly facts.
Validate 234374296.70 revenue, 83146289.06 GP, 154818868.68 expenses, -71672579.62 operating profit, 91025 units. Save NaijaHarvestFoods.pbix. Synthetic data; estimated profit not audited.
