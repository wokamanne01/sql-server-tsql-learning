/*
============================================================
Chapter 13: Removing a Column
Exercise 06: Removing a Column
============================================================
Objective:
You need to remove a column from a table.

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
ALTER TABLE dbo.Person
DROP COLUMN Last_Name;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Removing a Column
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
