/*
============================================================
Chapter 27: Transaction Log Backup
Exercise 04: Transaction Log Backup
============================================================
Objective:
You have been tasked with creating a backup solution that includes a point-in-time recovery ability while ensuring minimal data loss in the event of a required recovery.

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
BACKUP LOG AdventureWorks2014
TO DISK = 'C:\Apress\AdventureWorks2014.trn';
GO

If backing up the logs, one may desire a script that is a little more complex to allow for different log
backup files, rather than placing all log backups into the same backup file. To script a log backup and provide
this ability, one could employ a script such as the following:

DECLARE @DiskPath VARCHAR(256)
        , @DBName sysname = 'AdventureWorks2014';

SET @DiskPath = 'C:\Apress\' + @DBName + '_'
        + REPLACE(REPLACE(REPLACE(CONVERT(CHAR(19), GETDATE(), 126), ' ', '_'), '-',
                                                ''), ':', '') + '.trn';

BACKUP LOG @DBName
        TO DISK = @DiskPath
        WITH INIT,CHECKSUM,COMPRESSION;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Transaction Log Backup
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
