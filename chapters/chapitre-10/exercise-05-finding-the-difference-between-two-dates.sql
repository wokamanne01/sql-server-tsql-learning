/*
============================================================
Chapter 10: Finding the Difference Between Two Dates
Exercise 05: Finding the Difference Between Two Dates
============================================================
Objective:
You need to calculate the difference between two dates.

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
SELECT   TOP (5)
         ProductID,
         GETDATE() AS Today,
         EndDate,
         DATEDIFF(MONTH, EndDate, GETDATE()) AS ElapsedMonths
FROM     Production.ProductCostHistory
WHERE    EndDate IS NOT NULL
ORDER BY ProductID;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Finding the Difference Between Two Dates
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
