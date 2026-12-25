/*
============================================================
Chapter 13: Changing a Column
Exercise 04: Changing a Column
============================================================
Objective:
You need to modify the data type or properties of an existing column in a table.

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
ALTER COLUMN Last_Name VARCHAR(75) NULL;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Changing a Column
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
