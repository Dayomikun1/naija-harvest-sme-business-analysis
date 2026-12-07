USE NaijaHarvestFoods;
GO
SELECT ProductID,SUM(UnitsProduced) Produced,SUM(UnitsRejected) Rejected,SUM(UnitsProduced-UnitsRejected) Accepted,100.0*SUM(UnitsRejected)/NULLIF(SUM(UnitsProduced),0) RejectionPct FROM dbo.Production GROUP BY ProductID;
