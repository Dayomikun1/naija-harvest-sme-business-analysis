USE NaijaHarvestFoods;
GO
SELECT p.ProductName,SUM(s.QuantitySold) Units,SUM(s.NetRevenue_NGN) Revenue,SUM(s.EstimatedGrossProfit_NGN) GP FROM dbo.vw_SalesAnalysis s JOIN dbo.Products p ON s.ProductID=p.ProductID GROUP BY p.ProductName ORDER BY Revenue DESC;
