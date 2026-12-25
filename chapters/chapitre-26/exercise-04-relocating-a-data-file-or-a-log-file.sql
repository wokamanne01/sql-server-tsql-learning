/*
============================================================
Chapter 26: Relocating a Data File or a Log File
Exercise 04: Relocating a Data File or a Log File
============================================================
Objective:
You need to move a data or transaction log file from one physical location to another—for example, from one drive to another.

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
MODIFY FILE
(NAME = 'BookStoreArchive', FILENAME = 'O:\Apress\BookStoreArchive.mdf')
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Relocating a Data File or a Log File
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
