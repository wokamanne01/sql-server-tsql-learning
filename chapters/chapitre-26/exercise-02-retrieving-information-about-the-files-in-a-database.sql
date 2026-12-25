/*
============================================================
Chapter 26: Retrieving Information about the Files in a Database
Exercise 02: Retrieving Information about the Files in a Database
============================================================
Objective:
You want to view information about the files that make up a database.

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
SELECT  file_id, type_desc, name, physical_name, state_desc, size, max_size, growth,
is_percent_growth
FROM    BookStoreArchive.sys.database_files;

SELECT  file_id, type_desc, name, physical_name, state_desc, size, max_size, growth,
is_percent_growth
FROM    sys.master_files
WHERE   database_id = DB_ID('BookStoreArchive');

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Retrieving Information about the Files in a Database
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
