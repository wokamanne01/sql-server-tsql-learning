/*
============================================================
Chapter 13: Obtaining the Identity Value Used
Exercise 18: Obtaining the Identity Value Used
============================================================
Objective:
You need to know what the value is of the identity column for the row that you just inserted into a table.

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
SELECT @@IDENTITY, SCOPE_IDENTITY(), IDENT_CURRENT('dbo.Employees');

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Obtaining the Identity Value Used
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
