/*
============================================================
Chapter 27: Understanding Why the Transaction Log
Exercise 05: Understanding Why the Transaction Log
============================================================
Objective:
A database transaction log has grown larger than the data files and continues to grow larger by the day. You want to know why.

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
USE msdb;
GO

DECLARE @DBName VARCHAR(128) = 'AdventureWorks2014'

SELECT d.name,ca.backup_finish_date AS LastFullBackup
                ,bs.backup_finish_date AS LastLogBackup
        FROM sys.databases d
                LEFT OUTER JOIN msdb.dbo.backupset bs
                        ON d.name = bs.database_name
                        AND bs.type = 'l'
                OUTER APPLY (SELECT TOP 1 database_name,backup_finish_date
                                                FROM msdb.dbo.backupset
                                                WHERE database_name = d.name
                                                        AND type = 'D'
                                                ORDER BY backup_finish_date DESC) ca
        WHERE d.recovery_model_desc <> 'simple'
                AND bs.database_name IS NULL
                AND d.name = @DBName;
GO

If the database in question shows that it is in either the full or bulk-logged recovery models, and the
LastLogbackup column reports a NULL value (or the time is greater than the interval for the log backups),
then a log backup should be performed. See the following:

BACKUP LOG AdventureWorks2014
TO DISK = 'C:\Apress\AdventureWorks2014.trn';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Understanding Why the Transaction Log
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
