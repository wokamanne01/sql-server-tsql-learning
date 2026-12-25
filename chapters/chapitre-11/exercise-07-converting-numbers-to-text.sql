/*
============================================================
Chapter 11: Converting Numbers to Text
Exercise 07: Converting Numbers to Text
============================================================
Objective:
You have numeric values that you want to represent in human-readable form.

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
SELECT ProductID, Name,
       CONVERT(NVARCHAR, ListPrice, 1) AS 'Price',
       CONVERT(NVARCHAR, Weight) AS 'Weight'
FROM Production.Product
WHERE ListPrice > 0 AND Weight IS NOT NULL;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Converting Numbers to Text
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
