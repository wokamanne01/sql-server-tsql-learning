/*
============================================================
Chapter 06: Selecting from the Results of Another Query
Exercise 06: Selecting from the Results of Another Query
============================================================
Objective:
You have a query that needs to be used as a data source that is input into another query.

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
SELECT DISTINCT
        s.PurchaseOrderNumber
FROM    Sales.SalesOrderHeader s
        JOIN (SELECT  SalesOrderID
              FROM    Sales.SalesOrderDetail
              WHERE   UnitPrice BETWEEN 1900 AND 2000
             ) dt
        ON s.SalesOrderID = dt.SalesOrderID
ORDER BY s.PurchaseOrderNumber;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Selecting from the Results of Another Query
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
