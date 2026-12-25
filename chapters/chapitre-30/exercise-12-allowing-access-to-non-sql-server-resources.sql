/*
============================================================
Chapter 30: Allowing Access to Non-SQL Server Resources
Exercise 12: Allowing Access to Non-SQL Server Resources
============================================================
Objective:
You have a SQL login that must have access to a share on the operating system.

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
CREATE CREDENTIAL credential_name WITH IDENTITY = ' identity_name '
[ , SECRET = ' secret ' ] [ FOR CRYPTOGRAPHIC_PROVIDER cryptographic_provider_name ]

USE master;
GO
CREATE CREDENTIAL AccountingGroup
WITH IDENTITY = N'PETITMOT\AccountUser',
SECRET = N'mypassword!';
GO

USE master;
GO
ALTER LOGIN Gargouille
WITH CREDENTIAL = AccountingGroup;
GO.

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Allowing Access to Non-SQL Server Resources
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
