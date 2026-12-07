USE NaijaHarvestFoods;
GO
SELECT DATEFROMPARTS(YEAR(InvoiceDate),MONTH(InvoiceDate),1) Month,SUM(NetRevenue_NGN) Revenue,SUM(EstimatedGrossProfit_NGN) GP,SUM(QuantitySold) Units FROM dbo.vw_SalesAnalysis GROUP BY DATEFROMPARTS(YEAR(InvoiceDate),MONTH(InvoiceDate),1) ORDER BY Month;
