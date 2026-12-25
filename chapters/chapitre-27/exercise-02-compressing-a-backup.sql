/*
============================================================
Chapter 27: Compressing a Backup
Exercise 02: Compressing a Backup
============================================================
Objective:
As a database grows, disk space can be a fleeting commodity, and the space needed to store a full backup can be prohibitive. Thus, you want to compress your backup files to reduce disk space requirements.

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
BACKUP DATABASE AdventureWorks2014
TO DISK = 'C:\Apress\AdventureWorks2014compress.bak'
WITH COMPRESSION;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Compressing a Backup
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
