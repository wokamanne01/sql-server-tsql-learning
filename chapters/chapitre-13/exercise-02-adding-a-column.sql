/*
============================================================
Chapter 13: Adding a Column
Exercise 02: Adding a Column
============================================================
Objective:
You need to add a new column to an existing table.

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
ADD Last_Name VARCHAR(50) NULL;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Adding a Column
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
