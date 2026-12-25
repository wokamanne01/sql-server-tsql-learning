/*
============================================================
Chapter 29: Creating a Windows Login
Exercise 01: Creating a Windows Login
============================================================
Objective:
Your SQL Server instance is configured for mixed mode authentication. Now you need to add a Windows principal as a login within that instance.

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
CREATE LOGIN login_name
FROM  WINDOWS
[ WITH DEFAULT_DATABASE = database
| DEFAULT_LANGUAGE = language ]
| CERTIFICATE certname ASYMMETRIC KEY asym_key_name

USE master;
GO
CREATE LOGIN [PETITMOT\JeanLouis]
FROM WINDOWS
WITH DEFAULT_DATABASE = AdventureWorks2014,
DEFAULT_LANGUAGE = English;
GO

USE master;
GO
CREATE LOGIN [PETITMOT\Contenu]
FROM WINDOWS
WITH DEFAULT_DATABASE= AdventureWorks2014;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a Windows Login
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
