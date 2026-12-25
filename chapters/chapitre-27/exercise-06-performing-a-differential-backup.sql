/*
============================================================
Chapter 27: Performing a Differential Backup
Exercise 06: Performing a Differential Backup
============================================================
Objective:
You have discovered that full backups are taking too long to perform and require too much storage. You would like to decrease the backup duration and reduce the storage requirement.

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
TO DISK =  'C:\Apress\AdventureWorks2014_diff.bak'
WITH DIFFERENTIAL;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Performing a Differential Backup
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
