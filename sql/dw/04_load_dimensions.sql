USE AdventureWorksDW;
GO


-- Se inserto el contenido de la dimension DimDate --
DECLARE @StartDate DATE = '2000-01-01';
DECLARE @EndDate   DATE = '2030-12-31';

WHILE @StartDate <= @EndDate
BEGIN
    INSERT INTO DimDate (
        DateKey,
        FullDate,
        Day,
        Month,
        MonthName,
        Quarter,
        Year
    )
    VALUES (
        CONVERT(INT, FORMAT(@StartDate, 'yyyyMMdd')),
        @StartDate,
        DAY(@StartDate),
        MONTH(@StartDate),
        DATENAME(MONTH, @StartDate),
        DATEPART(QUARTER, @StartDate),
        YEAR(@StartDate)
    );

    SET @StartDate = DATEADD(DAY, 1, @StartDate);
END;

--Validación 
--SELECT COUNT(*) FROM DimDate;
--SELECT TOP 10 * FROM DimDate ORDER BY FullDate;
--SELECT * FROM DimDate WHERE FullDate = '2025-01-01';

-----------------------------------------------------------------------------------------------------------------------

--Insert para la dimensión Productos--
INSERT INTO DimProduct (
    ProductID,
    ProductName,
    ProductNumber,
    Category,
    Subcategory
)
SELECT
    p.ProductID,
    p.Name AS ProductName,
    p.ProductNumber,
    pc.Name AS Category,
    psc.Name AS Subcategory
FROM AdventureWorks2019.Production.Product p
LEFT JOIN AdventureWorks2019.Production.ProductSubcategory psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN AdventureWorks2019.Production.ProductCategory pc
    ON psc.ProductCategoryID = pc.ProductCategoryID;


--Validación
--SELECT COUNT(*) FROM DimProduct;
--SELECT TOP 10 * FROM DimProduct;
--SELECT Category, COUNT(*) FROM DimProduct GROUP BY Category;
-----------------------------------------------------------------------------------------------------------------------

--Insert para Clientes--

INSERT INTO DimCustomer (
    CustomerID,
    CustomerName,
    CustomerType,
    EmailAddress
)
SELECT
    c.CustomerID,
    CASE
        WHEN p.BusinessEntityID IS NOT NULL
            THEN CONCAT(p.FirstName, ' ', p.LastName)
        ELSE s.Name
    END AS CustomerName,
    CASE
        WHEN p.BusinessEntityID IS NOT NULL
            THEN 'Individual'
        ELSE 'Store'
    END AS CustomerType,
    ea.EmailAddress
FROM AdventureWorks2019.Sales.Customer c
LEFT JOIN AdventureWorks2019.Person.Person p
    ON c.PersonID = p.BusinessEntityID
LEFT JOIN AdventureWorks2019.Sales.Store s
    ON c.StoreID = s.BusinessEntityID
LEFT JOIN AdventureWorks2019.Person.EmailAddress ea
    ON p.BusinessEntityID = ea.BusinessEntityID;

--Validación
--SELECT COUNT(*) FROM DimCustomer;
--SELECT CustomerType, COUNT(*) FROM DimCustomer GROUP BY CustomerType;
--SELECT TOP 10 * FROM DimCustomer;

-----------------------------------------------------------------------------------------------------------------------

--Insert para territorio

INSERT INTO DimTerritory (
    TerritoryID,
    Country,
    Region
)
SELECT DISTINCT
    st.TerritoryID,
    cr.Name AS Country,
    sp.Name AS Region
FROM AdventureWorks2019.Sales.SalesTerritory st
JOIN AdventureWorks2019.Person.StateProvince sp
    ON st.CountryRegionCode = sp.CountryRegionCode
JOIN AdventureWorks2019.Person.CountryRegion cr
    ON sp.CountryRegionCode = cr.CountryRegionCode;


--Validación
--SELECT COUNT(*) FROM DimTerritory;
--SELECT Country, COUNT(*) FROM DimTerritory GROUP BY Country;
--SELECT TOP 10 * FROM DimTerritory;

-----------------------------------------------------------------------------------------------------------------------
--Borra los datos de la tabla

--TRUNCATE TABLE DimTerritory;
--GO


