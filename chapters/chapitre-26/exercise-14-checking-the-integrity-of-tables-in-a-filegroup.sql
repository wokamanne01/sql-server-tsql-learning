/*
============================================================
Chapter 26: Checking the Integrity of Tables in a Filegroup
Exercise 14: Checking the Integrity of Tables in a Filegroup
============================================================
Objective:
You want to perform CHECKDB on a database, but you want to limit it to running against a specific filegroup.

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
USE BookStoreArchive;
GO
DBCC CHECKFILEGROUP ('PRIMARY');
GO

DBCC results for 'BookStoreArchive'.
DBCC results for 'sys.sysrscols'.
There are 883 rows in 12 pages for object "sys.sysrscols".
DBCC results for 'sys.sysrowsets'.
There are 127 rows in 2 pages for object "sys.sysrowsets".
...
DBCC results for 'sys.syscommittab'.
There are 0 rows in 0 pages for object "sys.syscommittab".
DBCC results for 'sys.filetable_updates_2105058535'.
There are 0 rows in 0 pages for object "sys.filetable_updates_2105058535".
CHECKFILEGROUP found 0 allocation errors and 0 consistency errors in database
'BookStoreArchive'.
DBCC execution completed. If DBCC printed error messages, contact your system
administrator.

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Checking the Integrity of Tables in a Filegroup
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
