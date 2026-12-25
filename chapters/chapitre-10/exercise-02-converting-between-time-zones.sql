/*
============================================================
Chapter 10: Converting Between Time Zones
Exercise 02: Converting Between Time Zones
============================================================
Objective:
You need to convert a date/time value from one time zone to another.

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
SELECT SWITCHOFFSET(SYSDATETIMEOFFSET(), '+03:00');

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Converting Between Time Zones
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
