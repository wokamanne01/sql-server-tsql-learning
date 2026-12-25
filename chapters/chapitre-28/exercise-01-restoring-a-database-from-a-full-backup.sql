/*
============================================================
Chapter 28: Restoring a Database from a Full Backup
Exercise 01: Restoring a Database from a Full Backup
============================================================
Objective:
You have created a full backup of your database. Now you want to test the backup to ensure it is a good backup.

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
RESTORE DATABASE { database_name | @database_name_var } [ FROM <backup_device> [ ,...n ] ] [
WITH ] [Option Name ] [,...n]

USE master;
GO

Declare @BackupDate Char(8) = Convert(Varchar,GetDate(),112)
    ,@BackupPath Varchar(50);

Set @BackupPath= 'C:\Apress\TestDB_'+ @BackupDate + '.BAK';

BACKUP DATABASE TestDB
TO DISK = @BackupPath;
GO
-- Time passes, we make another backup to the same device
USE master;
GO

Declare @BackupDate Char(8) = Convert(Varchar,GetDate(),112)
    ,@BackupPath Varchar(50);

Set @BackupPath= 'C:\Apress\TestDB_'+ @BackupDate + '.BAK';

BACKUP DATABASE TestDB
TO DISK = @BackupPath;
GO

USE master;
GO

DECLARE @DeviceName VARCHAR(50);

SELECT @DeviceName = b.physical_device_name
        FROM msdb.dbo.backupset a
                INNER JOIN msdb.dbo.backupmediafamily b
                        ON a.media_set_id = b.media_set_id
        WHERE a.database_name = 'TestDB'
                AND a.type = 'D'
                 AND CONVERT(VARCHAR, a.backup_start_date, 112) = CONVERT(VARCHAR, GETDATE(), 112)
                AND a.position = 2;

RESTORE DATABASE TestDB
FROM DISK = @DeviceName
WITH FILE = 2, REPLACE;
GO

USE master;
GO

Declare @DeviceName Varchar(50);

Select @DeviceName = b.physical_device_name
    From msdb.dbo.backupset a
        INNER JOIN msdb.dbo.backupmediafamily b
        ON a.media_set_id = b.media_set_id
    Where a.database_name = 'TestDB'
        And a.type = 'D'
        And Convert(Varchar,a.backup_start_date,112) = Convert(Varchar,GetDate(),112);
RESTORE DATABASE TrainingDB
FROM DISK = @DeviceName
WITH FILE = 2,
MOVE 'TestDB' TO 'C:\Apress\TrainingDB.mdf',
MOVE 'TestDB_log' TO 'C:\Apress\TrainingDB_log.LDF';
GO

USE master;
GO
/* The path for each file should be changed to a path matching one
That exists on your system. */
BACKUP DATABASE TestDB
TO DISK = 'C:\Apress\TestDB_Stripe1.bak'

USE master;
GO
/* You should use the same file path for each file as specified
in the backup statement. */
RESTORE DATABASE TestDB
FROM DISK = 'C:\Apress\TestDB_Stripe1.bak'
    , DISK = 'C:\Apress\StripedBacks\TestDB_Stripe2.bak'
    , DISK = 'C:\Apress\StripedBacks\TestDB_Stripe3.bak'
    WITH FILE = 1, REPLACE;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Restoring a Database from a Full Backup
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
