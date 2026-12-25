/*
============================================================
Chapter 29: Viewing Windows Logins
Exercise 02: Viewing Windows Logins
============================================================
Objective:
You need to report on all Windows principals that have been added as logins in a SQL Server instance.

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
WHERE type_desc IN ('WINDOWS_LOGIN', 'WINDOWS_GROUP')
ORDER BY type_desc;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Viewing Windows Logins
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
