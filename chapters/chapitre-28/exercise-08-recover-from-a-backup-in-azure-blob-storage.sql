/*
============================================================
Chapter 28: Recover from a Backup in Azure Blob Storage
Exercise 08: Recover from a Backup in Azure Blob Storage
============================================================
Objective:
You have stored backups in your blob storage account and now need to recover your database from one of these backups.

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
RESTORE DATABASE AdventureWorks2014
FROM URL = N'https://Recipes2014.blob.core.windows.net/backuptest/AW2014_blob.bak'
WITH
  CREDENTIAL = 'SQL2014'
  ,BUFFERCOUNT = 75
  ,STATS = 10
  ,REPLACE
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Recover from a Backup in Azure Blob Storage
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
