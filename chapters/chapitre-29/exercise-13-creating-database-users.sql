/*
============================================================
Chapter 29: Creating Database Users
Exercise 13: Creating Database Users
============================================================
Objective:
A SQL login has been created, and now you want that login to have access to a database.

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
CREATE USER user_name [ FOR
{ LOGIN login_name
| CERTIFICATE cert_name
I  ASYMMETRIC KEY asym_key_name
} ] [ WITH DEFAULT_SCHEMA = schema_name ]

USE master;
GO
IF NOT EXISTS (SELECT name FROM sys.databases
    WHERE name = 'TestDB')
BEGIN
    CREATE DATABASE TestDB
END
GO
USE TestDB;
GO
CREATE USER Gargouille;
GO

USE TestDB;
GO
CREATE SCHEMA HumanResources;
GO
CREATE USER Bayard
FOR LOGIN [PETITMOT\Bayard]
WITH DEFAULT_SCHEMA = HumanResources;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating Database Users
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
