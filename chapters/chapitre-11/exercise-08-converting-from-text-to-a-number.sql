/*
============================================================
Chapter 11: Converting from Text to a Number
Exercise 08: Converting from Text to a Number
============================================================
Objective:
You want to compute a human-readable representation of a number to one of the binary equivalents used by SQL Server to store numeric types.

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
SELECT 0-CONVERT(DECIMAL, NationalIDNumber) AS 'Negative ID'
FROM HumanResources.Employee;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Converting from Text to a Number
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
