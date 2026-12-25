/*
============================================================
Chapter 29: Creating a SQL Server Login
Exercise 06: Creating a SQL Server Login
============================================================
Objective:
You need to create a SQL login for a user that does not have a Windows login.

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
[WITH PASSWORD = ' password ' [ HASHED ] [ MUST_CHANGE ],
SID = sid],
DEFAULT_DATABASE = database,
DEFAULT_LANGUAGE = language,
CHECK_EXPIRATION = { ON | OFF},
CHECK_POLICY = { ON | OFF},
CREDENTIAL = credential_name ]

USE master;
GO
CREATE LOGIN Gaston
WITH PASSWORD = 'Tr0isM0ts',
DEFAULT_DATABASE = AdventureWorks2014;
GO

USE master;
GO
CREATE LOGIN Aurora
WITH PASSWORD = 'ChangeMe' MUST_CHANGE
, CHECK_EXPIRATION = ON
, CHECK_POLICY = ON;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a SQL Server Login
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
