/*
============================================================
Chapter 27: Backing Up Certificates
Exercise 14: Backing Up Certificates
============================================================
Objective:
You have implemented certificates on your server for the purpose of creating encrypted backups. You want to ensure these certificates are available should the server crash.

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
BACKUP CERTIFICATE certname TO FILE = 'path_to_file'
    [ WITH PRIVATE KEY
      (
        FILE = 'path_to_private_key_file' ,
        ENCRYPTION BY PASSWORD = 'encryption_password'
        [ , DECRYPTION BY PASSWORD = 'decryption_password' ]
      )
    ]

USE master;
GO

BACKUP CERTIFICATE AW2014BackupCert
TO FILE = 'c:\Apress\AW2014BackupCert.cer'
WITH PRIVATE KEY ( FILE = 'C:\Apress\AW2014BackupCertKey.bak' ,
ENCRYPTION BY PASSWORD = 'SQL2014Rocks');
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Backing Up Certificates
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
