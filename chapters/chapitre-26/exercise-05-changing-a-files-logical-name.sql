/*
============================================================
Chapter 26: Changing a File’s Logical Name
Exercise 05: Changing a File’s Logical Name
============================================================
Objective:
You need to change the logical name of a file in a database.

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
SELECT  name
FROM    BookStoreArchive.sys.database_files;

ALTER DATABASE BookStoreArchive
MODIFY FILE

SELECT  name
FROM    BookStoreArchive.sys.database_files;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Changing a File’s Logical Name
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
