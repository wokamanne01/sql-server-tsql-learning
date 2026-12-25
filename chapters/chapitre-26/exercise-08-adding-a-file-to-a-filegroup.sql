/*
============================================================
Chapter 26: Adding a File to a Filegroup
Exercise 08: Adding a File to a Filegroup
============================================================
Objective:
You want to add a new file to a filegroup.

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
ADD FILE
(  NAME = 'BW2',
FILENAME = 'N:\Apress\FG2_BookStoreArchive.NDF' ,
SIZE = 1MB ,
MAXSIZE = 50MB,
FILEGROWTH = 5MB )
TO FILEGROUP FG2;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Adding a File to a Filegroup
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
