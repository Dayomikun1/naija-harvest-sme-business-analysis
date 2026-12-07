-- Replace C:\YourProjectFolder with the absolute path of your downloaded repository. SQL Server service must have read access. Run against a fresh database.
USE NaijaHarvestFoods;
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Products)
BULK INSERT dbo.Products FROM 'C:\YourProjectFolder\06_SQL_Queries\01_Data_Import\Products.csv' WITH (FORMAT='CSV', FIRSTROW=2, FIELDTERMINATOR=',', FIELDQUOTE='"', ROWTERMINATOR='0x0a', CODEPAGE='65001', CHECK_CONSTRAINTS);
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Customers)
BULK INSERT dbo.Customers FROM 'C:\YourProjectFolder\06_SQL_Queries\01_Data_Import\Customers.csv' WITH (FORMAT='CSV', FIRSTROW=2, FIELDTERMINATOR=',', FIELDQUOTE='"', ROWTERMINATOR='0x0a', CODEPAGE='65001', CHECK_CONSTRAINTS);
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Sales)
BULK INSERT dbo.Sales FROM 'C:\YourProjectFolder\06_SQL_Queries\01_Data_Import\Sales.csv' WITH (FORMAT='CSV', FIRSTROW=2, FIELDTERMINATOR=',', FIELDQUOTE='"', ROWTERMINATOR='0x0a', CODEPAGE='65001', CHECK_CONSTRAINTS);
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Production)
BULK INSERT dbo.Production FROM 'C:\YourProjectFolder\06_SQL_Queries\01_Data_Import\Production.csv' WITH (FORMAT='CSV', FIRSTROW=2, FIELDTERMINATOR=',', FIELDQUOTE='"', ROWTERMINATOR='0x0a', CODEPAGE='65001', CHECK_CONSTRAINTS);
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Inventory)
BULK INSERT dbo.Inventory FROM 'C:\YourProjectFolder\06_SQL_Queries\01_Data_Import\Inventory.csv' WITH (FORMAT='CSV', FIRSTROW=2, FIELDTERMINATOR=',', FIELDQUOTE='"', ROWTERMINATOR='0x0a', CODEPAGE='65001', CHECK_CONSTRAINTS);
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Expenses)
BULK INSERT dbo.Expenses FROM 'C:\YourProjectFolder\06_SQL_Queries\01_Data_Import\Expenses.csv' WITH (FORMAT='CSV', FIRSTROW=2, FIELDTERMINATOR=',', FIELDQUOTE='"', ROWTERMINATOR='0x0a', CODEPAGE='65001', CHECK_CONSTRAINTS);
GO
