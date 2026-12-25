/*
============================================================
Chapter 11: Discarding Decimal Places
Exercise 11: Discarding Decimal Places
============================================================
Objective:
You want to just “chop off” the digits past the decimal point. You don’t care about rounding at all. You just want zeros.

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
SELECT ROUND(123.99,0,1), ROUND(123.99,1,1), ROUND(123.99,-1,1);

------- ------- -------
 123.00  123.90  120.00

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Discarding Decimal Places
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
