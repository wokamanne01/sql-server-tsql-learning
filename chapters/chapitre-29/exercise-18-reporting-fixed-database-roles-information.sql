/*
============================================================
Chapter 29: Reporting Fixed Database Roles Information
Exercise 18: Reporting Fixed Database Roles Information
============================================================
Objective:
You need to provide a list of database roles and associated members per role.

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
EXECUTE sp_helpdbfixedrole;
GO

USE TestDB;
GO
EXECUTE sp_helprolemember;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Reporting Fixed Database Roles Information
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
