/*
============================================================
Chapter 29: Modifying a Database User
Exercise 15: Modifying a Database User
============================================================
Objective:
You want to modify the default schema for a database user.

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
ALTER USER user_name
WITH NAME = new_user_name DEFAULT_SCHEMA = schema_name

USE TestDB;
GO
CREATE SCHEMA Production;
GO
ALTER USER Gargouille
WITH DEFAULT_SCHEMA = Production;
GO

USE [master]
GO
CREATE LOGIN [PETITMOT\SQLTest] FROM WINDOWS
WITH DEFAULT_DATABASE=[TestDB];
GO
USE [TestDB]
GO
CREATE USER [PETITMOT\SQLTest]
FOR LOGIN [PETITMOT\SQLTest];
GO
ALTER USER [PETITMOT\SQLTest]
WITH DEFAULT_SCHEMA = Production;
GO

USE TestDB;
GO
ALTER USER Gargouille
WITH NAME = FeeDauphin;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Modifying a Database User
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
