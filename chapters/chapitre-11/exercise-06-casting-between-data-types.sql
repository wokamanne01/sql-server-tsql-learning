/*
============================================================
Chapter 11: Casting Between Data Types
Exercise 06: Casting Between Data Types
============================================================
Objective:
You want to guard against trouble when writing an expression involving values from more than one data type.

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
SELECT 6/100,
       CAST(6 AS DECIMAL(1,0)) / CAST(100 AS DECIMAL(3,0)),
       CAST(6.0/100.0 AS DECIMAL(3,2));

SELECT 6/100,
       CONVERT(DECIMAL(1,0), 6) / CONVERT(DECIMAL(3,0), 100),
       CONVERT(DECIMAL(3,2), 6.0/100.0);

--- ----------- ------
  0    0.060000   0.06

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Casting Between Data Types
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
