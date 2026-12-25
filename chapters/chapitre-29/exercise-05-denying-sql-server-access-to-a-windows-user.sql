/*
============================================================
Chapter 29: Denying SQL Server Access to a Windows User
Exercise 05: Denying SQL Server Access to a Windows User
============================================================
Objective:
You need to temporarily prevent a group of users from connecting to a SQL Server instance.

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
USE master;
GO
DENY CONNECT SQL TO [PETITMOT\Geraud];
GO

USE master;
GO
GRANT CONNECT SQL TO [PETITMOT\Geraud];
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Denying SQL Server Access to a Windows User
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
