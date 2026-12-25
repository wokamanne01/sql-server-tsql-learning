/*
============================================================
Chapter 06: Reusing Common Subqueries in a Query
Exercise 11: Reusing Common Subqueries in a Query
============================================================
Objective:
You have a query that utilizes the same subquery multiple times. You have noticed that changes to the subquery are becoming problematic because you occasionally miss making a change to one of the subquery instances. Chapter 6 ■ Advanced Sel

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
WITH cte AS
(
SELECT SalesOrderID
FROM   Sales.SalesOrderDetail
WHERE  UnitPrice BETWEEN 1900 AND 2000
)
SELECT  s.PurchaseOrderNumber
FROM    Sales.SalesOrderHeader s
WHERE   EXISTS (SELECT SalesOrderID
                FROM cte
                WHERE SalesOrderID = s.SalesOrderID );

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Reusing Common Subqueries in a Query
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
