USE NaijaHarvestFoods;
GO
WITH m AS (SELECT DATEFROMPARTS(YEAR(InvoiceDate),MONTH(InvoiceDate),1) Month,SUM(NetRevenue_NGN) Revenue FROM dbo.vw_SalesAnalysis GROUP BY DATEFROMPARTS(YEAR(InvoiceDate),MONTH(InvoiceDate),1)),p AS (SELECT *,LAG(Revenue) OVER(ORDER BY Month) PriorRevenue FROM m) SELECT *,100.0*(Revenue-PriorRevenue)/NULLIF(PriorRevenue,0) MoMPct,SUM(Revenue) OVER(ORDER BY Month ROWS UNBOUNDED PRECEDING) RunningRevenue FROM p ORDER BY Month;
