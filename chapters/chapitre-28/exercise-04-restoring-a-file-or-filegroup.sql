/*
============================================================
Chapter 28: Restoring a File or Filegroup
Exercise 04: Restoring a File or Filegroup
============================================================
Objective:
You have a database with multiple filegroups. You need to restore one of the filegroups.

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
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'VLTestDB')
BEGIN
CREATE DATABASE VLTestDB
ON PRIMARY
     ( NAME = N'VLTestDB',FILENAME =N'c:\Apress\VLTestDB.mdf'
    ,SIZE = 4072KB , FILEGROWTH = 0 ),
FILEGROUP FG2
     ( NAME = N'VLTestDB2', FILENAME =N'c:\Apress\VLTestDB2.ndf'
    , SIZE = 3048KB , FILEGROWTH = 1024KB )
    ,( NAME = N'VLTestDB3', FILENAME =N'c:\Apress\VLTestDB3.ndf'
    , SIZE = 3048KB , FILEGROWTH = 1024KB )
LOG ON
     ( NAME = N'VLTestDBLog', FILENAME =N'c:\Apress\VLTestDB_log.ldf'
    , SIZE = 1024KB , FILEGROWTH = 10%);

ALTER DATABASE VLTestDB
MODIFY FILEGROUP FG2 DEFAULT;

END

GO

USE master;
GO
BACKUP DATABASE VLTestDB
FILEGROUP = 'FG2'
TO DISK = 'C:\Apress\VLTestDB_FG2.bak'
WITH NAME = N'VLTestDB-Full Filegroup Backup',
SKIP, STATS = 20;
GO

BACKUP LOG VLTestDB
TO DISK = 'C:\Apress\VLTestDB_FG_Example.trn'
WITH NORECOVERY,NO_TRUNCATE,FORMAT;
GO

USE master;
GO
RESTORE DATABASE VLTestDB
FILEGROUP = 'FG2'
FROM DISK = 'C:\Apress\VLTestDB_FG2.bak'
WITH FILE = 1, NORECOVERY, REPLACE;
RESTORE LOG VLTestDB
FROM DISK = 'C:\Apress\VLTestDB_FG_Example.trn'
WITH FILE = 1, RECOVERY;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Restoring a File or Filegroup
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
