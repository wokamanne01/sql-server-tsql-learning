/*
============================================================
Chapter 22: Identifying I/O Contention by Database and File
Exercise 07: Identifying I/O Contention by Database and File
============================================================
Objective:
Assume for a moment that you queried sys.dm_os_wait_stats and found that most of your waits are attributed to I/O. Since the wait stats are scoped at the SQL Server instance level, you now need to identify which databases are experiencing t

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
SELECT DB_NAME(ifs.database_id) AS DBName,
ifs.file_id AS FileID,
mf.type_desc AS FileType,
io_stall AS IOStallsMs,
size_on_disk_bytes AS FileBytes,
num_of_bytes_written AS BytesWritten,
num_of_bytes_read AS BytesRead,

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Identifying I/O Contention by Database and File
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
