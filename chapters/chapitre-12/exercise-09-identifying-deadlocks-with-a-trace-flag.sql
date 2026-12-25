/*
============================================================
Chapter 12: Identifying Deadlocks with a Trace Flag
Exercise 09: Identifying Deadlocks with a Trace Flag
============================================================
Objective:
You are experiencing a high volume of deadlocks within your database. You need to find out what is causing the deadlocks.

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
If you are having deadlock trouble in your SQL Server instance, you can use this recipe to make sure
deadlocks are logged to the SQL Server log appropriately using the DBCC TRACEON, DBCC TRACEOFF, and
DBCC TRACESTATUS commands. These functions enable, disable, and check the status of trace flags.

DBCC TRACEON ( trace# [ ,...n ][ ,-1 ] ) [ WITH NO_INFOMSGS ]

WITH NO_INFOMSGS     When included in the command, WITH NO_INFOMSGS suppresses informational
                      messages from the DBCC output.

DBCC TRACESTATUS ( [ [ trace# [,...n ]][,][ -1 ]]) [ WITH NO_INFOMSGS ]

WITH NO_INFOMSGS     When included in the command, WITH NO_INFOMSGS suppresses informational
                      messages from the DBCC output.

DBCC TRACEOFF ( trace# [ ,.. .n ] [ , -1 ] ) [ WITH NO_INFOMSGS ]

WITH NO_INFOMSGS    When included in the command, WITH NO_INFOMSGS suppresses informational
                     messages from the DBCC output.

USE AdventureWorks2014;
GO
SET NOCOUNT ON;
WHILE 1=1
BEGIN
BEGIN TRANSACTION
UPDATE Purchasing.Vendor
SET CreditRating = 1
WHERE BusinessEntityID = 1494;
UPDATE Purchasing.Vendor
SET CreditRating = 2
WHERE BusinessEntityID = 1492;
COMMIT TRANSACTION
END

USE AdventureWorks2014;
GO
SET NOCOUNT ON;
WHILE 1=1
BEGIN
BEGIN TRANSACTION
UPDATE Purchasing.Vendor
SET CreditRating = 2
WHERE BusinessEntityID = 1492;
UPDATE Purchasing.Vendor
SET CreditRating = 1
WHERE BusinessEntityID = 1494;
COMMIT TRANSACTION
END

DBCC TRACEON (1222, -1)
GO
DBCC TRACESTATUS

DBCC TRACESTATUS shows the active traces running for both the local session and globally:

DBCC TRACEOFF (1222, -1)
GO
DBCC TRACESTATUS

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Identifying Deadlocks with a Trace Flag
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
