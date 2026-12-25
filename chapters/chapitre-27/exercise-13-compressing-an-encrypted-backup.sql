/*
============================================================
Chapter 27: Compressing an Encrypted Backup
Exercise 13: Compressing an Encrypted Backup
============================================================
Objective:
The encrypted backups are consuming a lot of storage and you are running short on storage. You would like to implement a solution to maintain the current backup retention as well as reduce the storage-space requirements for the backups.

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
While I already discussed the ability to compress a backup in SQL Server in this chapter, I left the discussion
for combining an encrypted backup with compression for this recipe. In prior versions of SQL Server,
backups were encrypted either by the use of a third-party app or by having the database encrypted with
TDE. In the latter of these two options, a compressed backup of a TDE-enabled database would provide no
space savings. In SQL Server 2014, that has changed with the introduction of the native backup encryption
option, which can be easily combined with the compression option.

USE master;
GO

BACKUP DATABASE AdventureWorks2014
TO DISK = N'C:\Apress\AdventureWorks2014_compenc.bak'
WITH
  COMPRESSION,
  ENCRYPTION
   (
   ALGORITHM = AES_256,
   SERVER CERTIFICATE = AW2014BackupCert
   ),
  STATS = 5
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Compressing an Encrypted Backup
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
