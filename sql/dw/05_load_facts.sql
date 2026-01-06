INSERT INTO FactSales (
    OrderDateKey,
    CustomerKey,
    ProductKey,
    TerritoryKey,
    SalesOrderID,
    SalesOrderDetailID,
    OrderQty,
    UnitPrice,
    DiscountAmount,
    TotalAmount
)
SELECT
    d.DateKey,
    dc.CustomerKey,
    dp.ProductKey,
    dt.TerritoryKey,

    soh.SalesOrderID,
    sod.SalesOrderDetailID,

    sod.OrderQty,
    sod.UnitPrice,
    sod.UnitPriceDiscount,
    (sod.OrderQty * sod.UnitPrice) - sod.UnitPriceDiscount
FROM AdventureWorks2019.Sales.SalesOrderDetail sod
JOIN AdventureWorks2019.Sales.SalesOrderHeader soh
    ON sod.SalesOrderID = soh.SalesOrderID

-- Dimensiones
JOIN DimDate d
    ON d.FullDate = CAST(soh.OrderDate AS DATE)

JOIN DimCustomer dc
    ON dc.CustomerID = soh.CustomerID

JOIN DimProduct dp
    ON dp.ProductID = sod.ProductID

JOIN DimTerritory dt
    ON dt.TerritoryID = soh.TerritoryID;



---Validaciones
SELECT COUNT(*) FROM FactSales;
SELECT COUNT(*) FROM AdventureWorks2019.Sales.SalesOrderDetail;
SELECT SUM(TotalAmount) FROM FactSales;




