/*
============================================================
Chapter 26: Increasing the Size of a Database File
Exercise 06: Increasing the Size of a Database File
============================================================
Objective:
You have a scheduled downtime for your database. During this downtime, you want to increase the database’s size to prevent autogrowth operations until your next scheduled downtime. Chapter 26 ■ Files, Filegroups, and Integrity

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
SELECT name, size FROM BookStoreArchive.sys.database_files;

ALTER DATABASE BookStoreArchive
MODIFY FILE
(NAME = 'BookStoreArchive_Data',
 SIZE = 5MB);

SELECT name, size FROM BookStoreArchive.sys.database_files;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Increasing the Size of a Database File
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
