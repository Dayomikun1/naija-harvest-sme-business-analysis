USE NaijaHarvestFoods;
GO
CREATE OR ALTER VIEW dbo.vw_MonthlyFinancial AS
WITH s AS (SELECT DATEFROMPARTS(YEAR(InvoiceDate),MONTH(InvoiceDate),1) Month,SUM(NetRevenue_NGN) Revenue,SUM(EstimatedCOGS_NGN) COGS,SUM(EstimatedGrossProfit_NGN) GP,SUM(QuantitySold) Units FROM dbo.vw_SalesAnalysis GROUP BY DATEFROMPARTS(YEAR(InvoiceDate),MONTH(InvoiceDate),1)), e AS (SELECT Month,SUM(Amount_NGN) Expenses FROM dbo.Expenses GROUP BY Month)
SELECT COALESCE(s.Month,e.Month) Month,s.Revenue,s.COGS,s.GP,s.Units,e.Expenses,s.GP-e.Expenses EstimatedOperatingProfit FROM s FULL JOIN e ON s.Month=e.Month;
