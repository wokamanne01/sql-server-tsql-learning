/*
============================================================
Chapter 27: Backing Up a Database Without Affecting the Normal
Exercise 10: Backing Up a Database Without Affecting the Normal
============================================================
Objective:
An up-to-date backup needs to be created that will not affect the normal sequence of backups. Chapter 27 ■ Backup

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
TO DISK =  'C:\Apress\AdventureWorks2014Copydiff.bak'
WITH COPY_ONLY;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Backing Up a Database Without Affecting the Normal
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
