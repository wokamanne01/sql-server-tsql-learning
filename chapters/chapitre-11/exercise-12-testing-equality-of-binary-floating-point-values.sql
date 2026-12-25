/*
============================================================
Chapter 11: Testing Equality of Binary Floating-Point Values
Exercise 12: Testing Equality of Binary Floating-Point Values
============================================================
Objective:
You are testing two binary floating-point values for equality, but the imprecision inherent in floating-point representation is causing values that you consider equal to be rejected as not equal.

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
DECLARE @r1 real = 0.95
DECLARE @f1 float = 0.95
IF ABS(@r1-@f1) < 0.000001
   SELECT 'Equal'
ELSE
   SELECT 'Not Equal'

-----
Equal

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Testing Equality of Binary Floating-Point Values
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
