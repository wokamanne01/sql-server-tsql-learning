/*
============================================================
Chapter 26: Setting the Default Filegroup
Exercise 09: Setting the Default Filegroup
============================================================
Objective:
You want to change the default filegroup so that new tables will be added to the files in that filegroup.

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
ALTER DATABASE BookStoreArchive
MODIFY FILEGROUP FG2 DEFAULT;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Setting the Default Filegroup
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
