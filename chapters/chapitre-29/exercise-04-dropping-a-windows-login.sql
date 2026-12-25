/*
============================================================
Chapter 29: Dropping a Windows Login
Exercise 04: Dropping a Windows Login
============================================================
Objective:
An employee has changed departments and no longer needs access to a SQL Server instance. You need to remove the employee’s login.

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
DROP LOGIN login_name

USE master;
GO
-- Windows Group login
DROP LOGIN [PETITMOT\Contenu];
-- Windows user login
DROP LOGIN [PETITMOT\JeanLouis];
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Dropping a Windows Login
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
