/*
============================================================
Chapter 29: Dropping a SQL Login
Exercise 10: Dropping a SQL Login
============================================================
Objective:
After an audit, you discover that a login exists that should have been removed some time ago. You now need to remove that login.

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
DROP LOGIN HyBrasil;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Dropping a SQL Login
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
