/*
============================================================
Chapter 27: Backing Up a Database
Exercise 01: Backing Up a Database
============================================================
Objective:
You want to do a full backup of the AdventureWorks2014 database to your C:\Apress\ folder using T-SQL.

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
Execute a BACKUP DATABASE statement. Specify TO DISK and provide the path and desired file name.
There are several options that can be used with the BACKUP DATABASE statement that will be covered in
the following recipes. Note that this example will perform a backup of the AdventureWorks2014 database,
which does not currently have any differential backups. If differential backups were present, the differential
recovery chain would be disrupted. More on differential backups will be discussed later in this chapter.
    The following example demonstrates using the BACKUP DATABASE statement and specifying the file
location where the backup will be stored:

BACKUP DATABASE AdventureWorks2014
TO DISK = 'C:\Apress\AdventureWorks2014.bak';
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Backing Up a Database
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
