/*
============================================================
Chapter 04: Testing for the Existence of a Row
Exercise 08: Testing for the Existence of a Row
============================================================
Objective:
You are writing a WHERE clause. You want to return rows from the table you are querying based upon the existence of related rows in some other table.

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
SELECT  s.PurchaseOrderNumber
FROM    Sales.SalesOrderHeader s
WHERE   EXISTS ( SELECT SalesOrderID
                 FROM   Sales.SalesOrderDetail sod
                 WHERE  sod.UnitPrice BETWEEN 1000 AND 2000
                        AND sod.SalesOrderID = s.SalesOrderID );

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Testing for the Existence of a Row
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
