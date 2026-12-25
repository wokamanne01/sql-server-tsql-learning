/*
============================================================
Chapter 13: Removing a Constraint
Exercise 16: Removing a Constraint
============================================================
Objective:
You need to remove a constraint from a table.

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
ALTER TABLE dbo.BooksRead
DROP CONSTRAINT CK_BooksRead_EndDate;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Removing a Constraint
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
