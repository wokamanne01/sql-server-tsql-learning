/*
============================================================
Chapter 27: Creating a Database Snapshot
Exercise 08: Creating a Database Snapshot
============================================================
Objective:
In preparation for a deployment, you need to create a backup of the database, but the full backup would take longer than the maintenance window you have been given. You need a means by which to quickly back up the database and still have ad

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

CREATE DATABASE AdventureWorks2014_SS ON
( NAME = AdventureWorks2014_Data, FILENAME =
'C:\Apress\AdventureWorks2014_SS.ss' )
AS SNAPSHOT OF AdventureWorks2014;
GO

USE master;
GO

SELECT DB_NAME(database_id) AS DBName,
     name AS FileName,
         type_desc,
         size
FROM sys.master_files
WHERE DB_NAME(database_id) LIKE 'AdventureWorks2014%'
        AND type_desc = 'ROWS';
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a Database Snapshot
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
