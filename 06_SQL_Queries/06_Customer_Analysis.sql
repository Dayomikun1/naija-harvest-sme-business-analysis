USE NaijaHarvestFoods;
GO
SELECT c.CustomerID,c.CustomerName,c.CustomerType,COUNT(DISTINCT s.InvoiceID) Invoices,SUM(s.NetRevenue_NGN) Revenue,SUM(s.EstimatedGrossProfit_NGN) GP FROM dbo.Customers c LEFT JOIN dbo.vw_SalesAnalysis s ON c.CustomerID=s.CustomerID GROUP BY c.CustomerID,c.CustomerName,c.CustomerType ORDER BY Revenue DESC; SELECT c.CustomerType,COUNT(DISTINCT c.CustomerID) Customers,SUM(s.NetRevenue_NGN) Revenue FROM dbo.Customers c LEFT JOIN dbo.vw_SalesAnalysis s ON c.CustomerID=s.CustomerID GROUP BY c.CustomerType;
