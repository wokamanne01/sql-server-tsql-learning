/*
============================================================
Chapter 06: Creating a New Table with the Results from a Query
Exercise 04: Creating a New Table with the Results from a Query
============================================================
Objective:
You need to have the result set from a query put into a new table.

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
IF OBJECT_ID('dbo.Sales') IS NOT NULL DROP TABLE dbo.Sales;
SELECT  *
INTO    dbo.Sales
FROM    Sales.SalesOrderDetail
WHERE   ModifiedDate = '2011-06-01T00:00:00.000';

SELECT  COUNT(*) AS QtyOfRows
FROM    dbo.Sales;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a New Table with the Results from a Query
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
