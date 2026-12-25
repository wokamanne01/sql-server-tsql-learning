/*
============================================================
Chapter 06: Filtering the Results from a Subquery
Exercise 05: Filtering the Results from a Subquery
============================================================
Objective:
You need to filter the results from one query based upon the results from another query. For instance, you want to retrieve all of the purchase order numbers for any order where there is a line-item unit price between $1,900 and $2,000.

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
                 FROM   Sales.SalesOrderDetail
                 WHERE  UnitPrice BETWEEN 1900 AND 2000
                        AND SalesOrderID = s.SalesOrderID )
ORDER BY s.PurchaseOrderNumber;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Filtering the Results from a Subquery
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
