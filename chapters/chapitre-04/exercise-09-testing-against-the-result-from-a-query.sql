/*
============================================================
Chapter 04: Testing Against the Result from a Query
Exercise 09: Testing Against the Result from a Query
============================================================
Objective:
You are writing a WHERE clause and wish to write a predicate involving the result from another query. For example, you wish to compare a value in a table against the maximum value in a related table.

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
SELECT  BusinessEntityID,
        SalesQuota AS CurrentSalesQuota
FROM    Sales.SalesPerson
WHERE   SalesQuota = (SELECT    MAX(SalesQuota)
                      FROM      Sales.SalesPerson
                     );

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Testing Against the Result from a Query
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
