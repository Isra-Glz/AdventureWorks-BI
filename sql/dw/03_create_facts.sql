USE AdventureWorksDW;

CREATE TABLE FactSales (
    SalesKey INT IDENTITY(1,1) PRIMARY KEY,

    OrderDateKey INT NOT NULL,
    CustomerKey INT NOT NULL,
    ProductKey INT NOT NULL,
    TerritoryKey INT NOT NULL,

    SalesOrderID INT,
    SalesOrderDetailID INT,

    OrderQty INT,
    UnitPrice MONEY,
    DiscountAmount MONEY,
    TotalAmount MONEY
);
GO
