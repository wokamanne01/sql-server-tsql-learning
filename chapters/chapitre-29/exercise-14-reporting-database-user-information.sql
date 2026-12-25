/*
============================================================
Chapter 29: Reporting Database User Information
Exercise 14: Reporting Database User Information
============================================================
Objective:
You want to query to find more information about a database user.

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
USE TestDB;
GO
EXECUTE sp_helpuser 'Gargouille';
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Reporting Database User Information
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
