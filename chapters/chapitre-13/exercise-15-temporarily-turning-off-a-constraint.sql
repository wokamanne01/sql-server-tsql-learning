/*
============================================================
Chapter 13: Temporarily Turning Off a Constraint
Exercise 15: Temporarily Turning Off a Constraint
============================================================
Objective:
You need to temporarily turn off a constraint on a table. For instance, you are performing a bulk-load process where you don’t need to verify that each row meets the constraint requirements.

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
ALTER TABLE dbo.Employees
NOCHECK CONSTRAINT CK_Employees_PhoneNumber;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Temporarily Turning Off a Constraint
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
