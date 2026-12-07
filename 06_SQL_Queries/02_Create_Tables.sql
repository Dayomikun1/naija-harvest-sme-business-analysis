-- ==================================================
-- Project: Naija Harvest Foods Ltd.
-- Phase B: SQL Database and Business Analysis
-- Script: 02_Create_Tables.sql
-- Purpose: Create relational database tables
-- ==================================================

USE NaijaHarvestFoods;
GO

-- 1. CREATE PRODUCTS TABLE

CREATE TABLE dbo.Products (
    ProductID VARCHAR(10) NOT NULL PRIMARY KEY,

    ProductName NVARCHAR(100) NOT NULL,

    Category NVARCHAR(50) NOT NULL,

    UnitOfMeasure NVARCHAR(30) NOT NULL,

    StandardSellingPrice_NGN DECIMAL(18,2)
        NOT NULL CHECK (StandardSellingPrice_NGN > 0)
);
GO


-- 2. CREATE CUSTOMERS TABLE

CREATE TABLE dbo.Customers (
    CustomerID VARCHAR(10) NOT NULL PRIMARY KEY,

    CustomerName NVARCHAR(100) NOT NULL,

    CustomerType NVARCHAR(30) NOT NULL,

    State NVARCHAR(50) NOT NULL,

    AcquisitionChannel NVARCHAR(50) NOT NULL,

    CustomerStartDate DATE NOT NULL,

    CustomerStatus NVARCHAR(30) NOT NULL
);
GO


-- 3. CREATE SALES TABLE

CREATE TABLE dbo.Sales (
    SalesLineID VARCHAR(15) NOT NULL PRIMARY KEY,

    InvoiceID VARCHAR(15) NOT NULL,

    InvoiceDate DATE NOT NULL,

    ProductID VARCHAR(10) NOT NULL,

    CustomerID VARCHAR(10) NOT NULL,

    QuantitySold INT NOT NULL
        CHECK (QuantitySold > 0),

    UnitSellingPrice_NGN DECIMAL(18,2) NOT NULL
        CHECK (UnitSellingPrice_NGN > 0),

    DiscountAmount_NGN DECIMAL(18,2) NOT NULL
        CHECK (DiscountAmount_NGN >= 0),

    UnitCostAtSale_NGN DECIMAL(18,2) NOT NULL
        CHECK (UnitCostAtSale_NGN >= 0),

    CONSTRAINT FK_Sales_Products
        FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID),

    CONSTRAINT FK_Sales_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID)
);
GO

-- 4. CREATE PRODUCTION TABLE

CREATE TABLE dbo.Production (
    ProductionRecordID VARCHAR(20) NOT NULL PRIMARY KEY,

    Month DATE NOT NULL,

    ProductID VARCHAR(10) NOT NULL,

    UnitsProduced INT NOT NULL
        CHECK (UnitsProduced >= 0),

    UnitsRejected INT NOT NULL
        CHECK (UnitsRejected >= 0),

    ProductionHours DECIMAL(10,2) NOT NULL
        CHECK (ProductionHours > 0),

    ProductionBatchCount INT NOT NULL
        CHECK (ProductionBatchCount > 0),

    CONSTRAINT FK_Production_Products
        FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID),

    CONSTRAINT UQ_Production_Month_Product
        UNIQUE (Month, ProductID),

    CONSTRAINT CK_Production_Rejected
        CHECK (UnitsRejected <= UnitsProduced)
);
GO


-- 5. CREATE INVENTORY TABLE

CREATE TABLE dbo.Inventory (
    InventoryRecordID VARCHAR(20) NOT NULL PRIMARY KEY,

    Month DATE NOT NULL,

    ProductID VARCHAR(10) NOT NULL,

    OpeningStock INT NOT NULL
        CHECK (OpeningStock >= 0),

    ProductionReceipts INT NOT NULL
        CHECK (ProductionReceipts >= 0),

    UnitsSold INT NOT NULL
        CHECK (UnitsSold >= 0),

    StockWriteOffs INT NOT NULL
        CHECK (StockWriteOffs >= 0),

    ClosingStock INT NOT NULL
        CHECK (ClosingStock >= 0),

    CONSTRAINT FK_Inventory_Products
        FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID),

    CONSTRAINT UQ_Inventory_Month_Product
        UNIQUE (Month, ProductID),

    CONSTRAINT CK_Inventory_Balance
        CHECK (
            ClosingStock = OpeningStock
            + ProductionReceipts
            - UnitsSold
            - StockWriteOffs
        )
);
GO

-- 6. CREATE EXPENSES TABLE

CREATE TABLE dbo.Expenses (
    ExpenseID VARCHAR(20) NOT NULL PRIMARY KEY,

    Month DATE NOT NULL,

    ExpenseCategory NVARCHAR(100) NOT NULL,

    Amount_NGN DECIMAL(18,2) NOT NULL
        CHECK (Amount_NGN >= 0),

    CostType NVARCHAR(20) NOT NULL
        CHECK (CostType IN ('Fixed', 'Variable')),

    Department NVARCHAR(50) NOT NULL,

    Description NVARCHAR(255) NOT NULL
);
GO