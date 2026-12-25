/*
============================================================
Chapter 13: Adding a Column that Requires Data
Exercise 03: Adding a Column that Requires Data
============================================================
Objective:
You need to add a new column to an existing table, and you need to create it so as to have NOT NULL values.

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
ADD IsActive BIT NOT NULL
CONSTRAINT DF__Person__IsActive DEFAULT (0);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Adding a Column that Requires Data
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
