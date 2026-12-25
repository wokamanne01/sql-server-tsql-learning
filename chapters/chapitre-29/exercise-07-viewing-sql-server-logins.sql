/*
============================================================
Chapter 29: Viewing SQL Server Logins
Exercise 07: Viewing SQL Server Logins
============================================================
Objective:
During an audit, a request has been submitted to you to provide a list of all SQL logins. Chapter 29 ■ Principals and Users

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
SELECT name, sid
FROM sys.server_principals
WHERE type_desc IN ('SQL_LOGIN')
ORDER BY name;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Viewing SQL Server Logins
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
