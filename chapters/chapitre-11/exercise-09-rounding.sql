/*
============================================================
Chapter 11: Rounding
Exercise 09: Rounding
============================================================
Objective:
You want to round a number value to a specific number of decimal places.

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
SELECT EndOfDayRate,
       ROUND(EndOfDayRate,0) AS EODR_Dollar,
       ROUND(EndOfDayRate,2) AS EODR_Cent
FROM Sales.CurrencyRate;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Rounding
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
