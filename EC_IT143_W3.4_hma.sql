/*****************************************************************************************************************
NAME: Hasashya Muhammad Ali   My Script Name:  AdventureWorks question and answer SQL Script 3.4
PURPOSE: My script purpose is to give answers to questions in 3.4 assignment

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     04/18/2026   ALI       1. Built this script for EC IT440, IT143.001 - Database Design and Analysis


RUNTIME: 
Xm Xs

NOTES: 
This is where I talk about what this script is, why I built it, and other stuff...
 
******************************************************************************************************************/

-- Q1: What are the top ten most expensive products by list price?
-- A1:  the solution to the answer is...

SELECT TOP 10
    Name          AS product_name,
    ListPrice     AS list_price
FROM Production.Product
ORDER BY ListPrice DESC;

-- Q2: How many employees does AdventureWorks currently have?
-- A2:  the solution to the answer is...

SELECT 
    COUNT(*) AS total_employees
FROM HumanResources.Employee;

-- Q3: Provide a list showing each product name, its category, 
--      and its list price, sorted from most to least expensive.
-- A3:  the solution to the answer is...

SELECT 
    p.Name              AS product_name,
    pc.Name             AS category,
    p.ListPrice         AS list_price
FROM Production.Product p
JOIN Production.ProductSubcategory ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
JOIN Production.ProductCategory pc
    ON ps.ProductCategoryID = pc.ProductCategoryID
ORDER BY p.ListPrice DESC;

-- Q4: Provide a list of all employees along with their 
--        department name and the shift they work.
-- A4:  the solution to the answer is...

SELECT 
    p.FirstName + ' ' + p.LastName   AS employee_name,
    d.Name                            AS department,
    s.Name                            AS shift
FROM HumanResources.Employee e
JOIN Person.Person p
    ON e.BusinessEntityID = p.BusinessEntityID
JOIN HumanResources.EmployeeDepartmentHistory edh
    ON e.BusinessEntityID = edh.BusinessEntityID
JOIN HumanResources.Department d
    ON edh.DepartmentID = d.DepartmentID
JOIN HumanResources.Shift s
    ON edh.ShiftID = s.ShiftID
WHERE edh.EndDate IS NULL;

-- Q5: How many orders were placed in each territory during 2013?
-- Provide territory name, total orders, and total order value,
-- sorted by total order value highest to lowest.
-- A5:  the solution to the answer is...

SELECT 
    st.Name                        AS territory_name,
    COUNT(soh.SalesOrderID)        AS total_orders,
    SUM(soh.TotalDue)              AS total_order_value
FROM Sales.SalesOrderHeader soh
JOIN Sales.SalesTerritory st
    ON soh.TerritoryID = st.TerritoryID
WHERE YEAR(soh.OrderDate) = 2013
GROUP BY st.Name
ORDER BY total_order_value DESC;

-- Q6:   Which ten products have the highest difference between 
--      list price and standard cost? Include product name, category, list price,
--          standard cost, and difference, sorted by difference largest to smallest.
-- A6:  the solution to the answer is...

SELECT TOP 10
    p.Name                          AS product_name,
    pc.Name                         AS category,
    p.ListPrice                     AS list_price,
    p.StandardCost                  AS standard_cost,
    (p.ListPrice - p.StandardCost)  AS price_cost_difference
FROM Production.Product p
JOIN Production.ProductSubcategory ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
JOIN Production.ProductCategory pc
    ON ps.ProductCategoryID = pc.ProductCategoryID
WHERE p.ListPrice > 0
ORDER BY price_cost_difference DESC;

-- Q7:   List all tables in AdventureWorks that contain a column named BusinessEntityID.
-- A7:  the solution to the answer is...

SELECT 
    TABLE_SCHEMA    AS schema_name,
    TABLE_NAME      AS table_name,
    COLUMN_NAME     AS column_name
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME = 'BusinessEntityID'
ORDER BY TABLE_SCHEMA, TABLE_NAME;

-- Q8:   List all columns and their data types found in the HumanResources.Employee table.
-- A8:  the solution to the answer is...

SELECT 
    COLUMN_NAME     AS column_name,
    DATA_TYPE       AS data_type,
    IS_NULLABLE     AS is_nullable
FROM INFORMATION_SCHEMA.COLUMNS
WHERE 
    TABLE_SCHEMA = 'HumanResources'
    AND TABLE_NAME = 'Employee'
ORDER BY ORDINAL_POSITION;



SELECT GETDATE() AS my_date;