/*
============================================================
Chapter 27: Backing Up to Multiple Files
Exercise 16: Backing Up to Multiple Files
============================================================
Objective:
You wish to utilize multiple backup paths because of inadequate storage space on any single path.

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
TO DISK = 'C:\Apress\AdventureWorks2014_01.bak'
, DISK = 'C:\Apress\AdventureWorks2014_02.bak'
WITH COMPRESSION
        ,STATS = 5;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Backing Up to Multiple Files
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
