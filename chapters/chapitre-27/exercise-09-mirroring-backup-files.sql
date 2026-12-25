/*
============================================================
Chapter 27: Mirroring Backup Files
Exercise 09: Mirroring Backup Files
============================================================
Objective:
You want to ensure that multiple backups are written to different disks/tapes without affecting the backup media set or having to manually copy the backup files.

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
BACKUP DATABASE AdventureWorks2014
TO DISK =  'C:\Apress\AdventureWorks2014.bak'
MIRROR TO DISK = 'C:\Apress\MirroredBackup\AdventureWorks2014.bak'
WITH
   FORMAT,
   MEDIANAME = 'AdventureWorksSet1';
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Mirroring Backup Files
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
