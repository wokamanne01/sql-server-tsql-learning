/*
============================================================
Chapter 14: Indexing a View
Exercise 09: Indexing a View
============================================================
Objective:
You need to optimize the performance of a view that is defined against multiple tables, all of which have infrequent data modifications.

Environment:
Microsoft SQL Server 2022
SQL Server Management Studio (SSMS)

Database:
AdventureWorks2014 / TSQL_Practice (depending on exercise)

Author:
Anne WOKAM

Status:
Terminé et validé
============================================================
*/

-- Step 1: Review the source-derived SQL example below.
Create an index on the view. An indexed view will allow you to materialize the results of the view as a
physical object, similar to a regular table and associated indexes. This allows the SQL Server query optimizer
to retrieve results from a single physical area instead of having to process the view definition query each time
it is called.
    To create an indexed view, you are required to use the WITH SCHEMABINDING option, which binds the
view to the schema of the underlying tables. This prevents any changes in the base table that would impact
the view definition. The WITH SCHEMABINDING option also adds additional requirements to the view’s SELECT
definition. Object references in a schema-bound view must include the two-part schema.object naming
convention, and all referenced objects have to be located in the same database.
    In the following example, a view is created using the SCHEMABINDING option:

CREATE VIEW dbo.v_Product_Sales_By_LineTotal
WITH SCHEMABINDING
AS
SELECT  p.ProductID,
        p.Name AS ProductName,
        SUM(LineTotal) AS LineTotalByProduct,
        COUNT_BIG(*) AS LineItems
FROM    Sales.SalesOrderDetail s
        INNER JOIN Production.Product p
            ON s.ProductID = p.ProductID
GROUP BY p.ProductID,
        p.Name;
GO

SET STATISTICS IO ON;
GO

SELECT TOP 5
        ProductName,
        LineTotalByProduct
FROM    dbo.v_Product_Sales_By_LineTotal
ORDER BY LineTotalByProduct DESC ;
GO

CREATE UNIQUE CLUSTERED INDEX UCI_v_Product_Sales_By_LineTotal
ON dbo.v_Product_Sales_By_LineTotal (ProductID);
GO
CREATE NONCLUSTERED INDEX NI_v_Product_Sales_By_LineTotal
ON dbo.v_Product_Sales_By_LineTotal (ProductName);
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Indexing a View
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
