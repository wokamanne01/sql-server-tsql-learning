/*
============================================================
Chapter 29: Removing a Database User from the Database
Exercise 16: Removing a Database User from the Database
============================================================
Objective:
While maintaining a SQL Server instance, you have found a database user exists for a login that was removed the prior month. You want to now remove this database user.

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
DROP USER user_name

USE TestDB;
GO
DROP USER FeeDauphin;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Removing a Database User from the Database
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
