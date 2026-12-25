/*
============================================================
Chapter 28: Recover a Certificate
Exercise 09: Recover a Certificate
============================================================
Objective:
You need to migrate an instance of SQL Server to a new server. One of the tasks for the migration is to restore the certificates used for TDE and for backup to the new server in order to maintain operations with as little change as feasible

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
SELECT c.name,c.start_date,c.pvt_key_encryption_type_desc,c.pvt_key_last_backup_date
        FROM sys.certificates c
        WHERE name = 'AW2014BackupCert';
GO

DROP CERTIFICATE AW2014BackupCert;
GO

CREATE CERTIFICATE AW2014BackupCert
FROM FILE ='c:\Apress\AW2014BackupCert.cer'
WITH PRIVATE KEY(FILE='C:\Apress\AW2014BackupCertKey.bak'
    ,DECRYPTION BY PASSWORD='SQL2014Rocks');
GO

SELECT c.name,c.start_date,c.pvt_key_encryption_type_desc,c.pvt_key_last_backup_date
        FROM sys.certificates c
        WHERE name = 'AW2014BackupCert';
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Recover a Certificate
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
