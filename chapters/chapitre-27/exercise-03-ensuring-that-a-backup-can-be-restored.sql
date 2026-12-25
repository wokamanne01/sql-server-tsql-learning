/*
============================================================
Chapter 27: Ensuring That a Backup Can Be Restored
Exercise 03: Ensuring That a Backup Can Be Restored
============================================================
Objective:
Backing up a database is straightforward, but you want to make sure that the backup is not corrupt and can be successfully restored.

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
USE master;
GO
BACKUP DATABASE AdventureWorks2014
TO  DISK = 'C:\Apress\AdventureWorks2014check.bak'
WITH CHECKSUM;

USE master;
GO
RESTORE VERIFYONLY
FROM  DISK = 'C:\Apress\AdventureWorks2014check.bak'
WITH CHECKSUM;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Ensuring That a Backup Can Be Restored
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
