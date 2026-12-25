/*
============================================================
Chapter 20: Nesting Triggers
Exercise 11: Nesting Triggers
============================================================
Objective:
Your trigger inserts data into another table that has triggers defined. You want to control whether the data modifications performed in a trigger will cause additional triggers to fire.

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
USE master ;
GO
-- Disable nesting
EXEC sp_configure 'nested triggers', 0 ;
RECONFIGURE WITH OVERRIDE ;
GO
-- Enable nesting
EXEC sp_configure 'nested triggers', 1 ;
RECONFIGURE WITH OVERRIDE ;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Nesting Triggers
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
