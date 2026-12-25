/*
============================================================
Chapter 11: Writing Mathematical Expressions
Exercise 05: Writing Mathematical Expressions
============================================================
Objective:
You are working with number values and want to write expressions to compute new values.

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
DECLARE @cur_bal decimal(7,2) = 94235.49
DECLARE @new_bal decimal(7,2)

SET @new_bal = @cur_bal - (500.00 - ROUND(@cur_bal * 0.06 / 12.00, 2))
SELECT @new_bal;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Writing Mathematical Expressions
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
