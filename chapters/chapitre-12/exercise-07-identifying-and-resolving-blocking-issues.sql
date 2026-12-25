/*
============================================================
Chapter 12: Identifying and Resolving Blocking Issues
Exercise 07: Identifying and Resolving Blocking Issues
============================================================
Objective:
You need to identify any blocking processes, and associated TSQL being executed, within your database.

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
WITH STATUSONLY      Some KILL statements take longer to roll back a transaction than others
                       (depending on the scope of updates being performed by the session). To check
                         the status of a rollback, you can use WITH STATUSONLY to get an estimate of
                          rollback time.

USE AdventureWorks2014;
GO
BEGIN TRAN
UPDATE Production.ProductInventory
SET Quantity = 400
WHERE ProductID = 1 AND LocationID = 1;

USE AdventureWorks2014;
GO
BEGIN TRAN
UPDATE Production.ProductInventory
SET Quantity = 406
WHERE ProductID = 1 AND LocationID = 1;

SELECT blocking_session_id, wait_duration_ms, session_id
FROM sys.dm_os_waiting_tasks
WHERE blocking_session_id IS NOT NULL;
GO

SELECT t.text
FROM sys.dm_exec_connections c
CROSS APPLY sys.dm_exec_sql_text (c.most_recent_sql_handle) t
WHERE c.session_id = 53; --use the blocking_session_id from the previous query
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Identifying and Resolving Blocking Issues
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
