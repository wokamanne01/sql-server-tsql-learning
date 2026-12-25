/*
============================================================
Chapter 11: Treating Nulls as Zeros
Exercise 13: Treating Nulls as Zeros
============================================================
Objective:
You are writing expressions with numeric values that might be null. You want to treat nulls as zero.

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
SELECT SpecialOfferID, MaxQty, COALESCE(MaxQty, 0) AS MaxQtyAlt
FROM Sales.SpecialOffer;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Treating Nulls as Zeros
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
