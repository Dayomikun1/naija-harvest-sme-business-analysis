USE NaijaHarvestFoods;
GO
SELECT ProductID,SUM(UnitsSold) Sold,SUM(StockWriteOffs) WriteOffs,AVG(CAST(OpeningStock+ClosingStock AS decimal(18,2))/2) AvgStock FROM dbo.Inventory GROUP BY ProductID; SELECT ProductID,ClosingStock FROM dbo.Inventory WHERE Month='20251201';
