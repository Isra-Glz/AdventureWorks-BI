USE AdventureWorksDW;
GO

CREATE TABLE DimDate (
    DateKey INT NOT NULL PRIMARY KEY,
    FullDate DATE NOT NULL,
    Year INT NOT NULL,
    Quarter INT NOT NULL,
    Month INT NOT NULL,
    MonthName VARCHAR(20) NOT NULL,
    Day INT NOT NULL
);
GO

CREATE TABLE DimProduct (
    ProductKey INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    ProductName VARCHAR(255) NOT NULL,
    ProductNumber VARCHAR(50),
    Category VARCHAR(100),
    Subcategory VARCHAR(100)
);
GO


CREATE TABLE DimCustomer (
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    CustomerName VARCHAR(255),
    CustomerType VARCHAR(50),
    EmailAddress VARCHAR(255)
);
GO


CREATE TABLE DimTerritory (
    TerritoryKey INT IDENTITY(1,1) PRIMARY KEY,
    TerritoryID INT,
    Country VARCHAR(100),
    Region VARCHAR(100),
    City VARCHAR(100)
);
GO

