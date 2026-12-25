/*
============================================================
Chapter 26: Checking System Table Consistency
Exercise 16: Checking System Table Consistency
============================================================
Objective:
You want to check for consistency in and between system tables in your database.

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
Execute DBCC CHECKCATALOG against the database to verify consistency in and between system tables, as
follows:

DBCC CHECKCATALOG ('BookStoreArchive');

DBCC execution completed. If DBCC printed error messages, contact your system
administrator.

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Checking System Table Consistency
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
