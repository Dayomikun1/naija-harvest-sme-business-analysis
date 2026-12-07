USE NaijaHarvestFoods;
GO
SELECT c.State,COUNT(DISTINCT c.CustomerID) Customers,SUM(s.NetRevenue_NGN) Revenue,SUM(s.EstimatedGrossProfit_NGN) GP FROM dbo.Customers c LEFT JOIN dbo.vw_SalesAnalysis s ON c.CustomerID=s.CustomerID GROUP BY c.State ORDER BY Revenue DESC;
