USE NaijaHarvestFoods;
GO
CREATE OR ALTER VIEW dbo.vw_SalesAnalysis AS SELECT s.*,QuantitySold*UnitSellingPrice_NGN GrossSales_NGN,QuantitySold*UnitSellingPrice_NGN-DiscountAmount_NGN NetRevenue_NGN,QuantitySold*UnitCostAtSale_NGN EstimatedCOGS_NGN,QuantitySold*(UnitSellingPrice_NGN-UnitCostAtSale_NGN)-DiscountAmount_NGN EstimatedGrossProfit_NGN FROM dbo.Sales s;
