/*
============================================================
Chapter 24: Updating Statistics Across All Tables
Exercise 10: Updating Statistics Across All Tables
============================================================
Objective:
You want to update statistics across all tables in the current database.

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
USE AdventureWorks2014;
GO
EXECUTE sp_updatestats;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Updating Statistics Across All Tables
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
