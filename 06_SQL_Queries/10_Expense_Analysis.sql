USE NaijaHarvestFoods;
GO
SELECT ExpenseCategory,SUM(Amount_NGN) Expenses FROM dbo.Expenses GROUP BY ExpenseCategory ORDER BY Expenses DESC; SELECT CostType,SUM(Amount_NGN) Expenses FROM dbo.Expenses GROUP BY CostType;
