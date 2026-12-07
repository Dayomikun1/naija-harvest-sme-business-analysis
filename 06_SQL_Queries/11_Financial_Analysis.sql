USE NaijaHarvestFoods;
GO
WITH s AS (SELECT YEAR(InvoiceDate) Yr,SUM(NetRevenue_NGN) Revenue,SUM(EstimatedGrossProfit_NGN) GP FROM dbo.vw_SalesAnalysis GROUP BY YEAR(InvoiceDate)),e AS (SELECT YEAR(Month) Yr,SUM(Amount_NGN) Expenses FROM dbo.Expenses GROUP BY YEAR(Month)) SELECT s.Yr,s.Revenue,s.GP,e.Expenses,s.GP-e.Expenses EstimatedOperatingProfit,100.0*(s.GP-e.Expenses)/NULLIF(s.Revenue,0) OperatingMarginPct FROM s JOIN e ON s.Yr=e.Yr ORDER BY s.Yr;
