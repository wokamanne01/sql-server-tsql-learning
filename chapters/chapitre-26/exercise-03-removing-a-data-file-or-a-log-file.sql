/*
============================================================
Chapter 26: Removing a Data File or a Log File
Exercise 03: Removing a Data File or a Log File
============================================================
Objective:
You need to remove a data file or transaction log file from a database.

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
ALTER DATABASE BookStoreArchive REMOVE FILE BookStoreArchive2;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Removing a Data File or a Log File
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
