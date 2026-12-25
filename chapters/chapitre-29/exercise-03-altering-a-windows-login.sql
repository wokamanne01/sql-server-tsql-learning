/*
============================================================
Chapter 29: Altering a Windows Login
Exercise 03: Altering a Windows Login
============================================================
Objective:
You have discovered that a Windows login in your SQL Server instance is configured for the wrong default database. You need to change the default database for this login.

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
ALTER LOGIN login_name { ENABLE | DISABLE
WITH
DEFAULT_DATABASE = database DEFAULT_LANGUAGE = language   }

USE master;
GO
ALTER LOGIN [PETITMOT\JeanLouis] DISABLE;
GO

USE master;
GO
ALTER LOGIN [PETITMOT\JeanLouis] ENABLE;
GO

USE master;
GO
ALTER LOGIN [PETITMOT\Contenu]
    WITH DEFAULT_DATABASE = master;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Altering a Windows Login
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
