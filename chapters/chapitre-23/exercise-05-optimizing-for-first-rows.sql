/*
============================================================
Chapter 23: Optimizing for First Rows
Exercise 05: Optimizing for First Rows
============================================================
Objective:
You want the optimizer to favor execution plans that will return some number of rows very quickly. For example, you are writing a query for an interactive application and would like to display the first screen full of results as soon as pos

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
SELECT  ProductID, TransactionID, ReferenceOrderID
FROM    Production.TransactionHistory
ORDER BY ProductID
OPTION (FAST 20);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Optimizing for First Rows
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
