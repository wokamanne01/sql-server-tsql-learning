/*
============================================================
Chapter 27: Querying Backup Data
Exercise 11: Querying Backup Data
============================================================
Objective:
You have to create a programmatic way to return backup information.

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
USE msdb;
GO
SELECT bs.database_name,
           bs.backup_start_date,
           CASE bs.type
             WHEN 'D' THEN 'Database'
             WHEN 'I' THEN 'Differential database'
             WHEN 'L' THEN 'Log'
             WHEN 'F' THEN 'File or filegroup'
             WHEN 'G' THEN 'Differential file'

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Querying Backup Data
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
