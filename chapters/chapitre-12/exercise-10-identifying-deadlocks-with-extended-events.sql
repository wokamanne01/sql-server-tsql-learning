/*
============================================================
Chapter 12: Identifying Deadlocks with Extended Events
Exercise 10: Identifying Deadlocks with Extended Events
============================================================
Objective:
You are experiencing a high volume of deadlocks within your database. You need to find out the causes of the deadlocks.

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
If you are having deadlock trouble in your SQL Server instance, follow this recipe to make sure deadlocks are
logged to a file on the filesystem for later review by the DBA team.
    To demonstrate this recipe, a deadlock will be simulated. In a new query editor window, I will reuse the
code from the previous section (relisted here) to cause a deadlock:

USE AdventureWorks2014;
GO
SET NOCOUNT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
WHILE 1=1
BEGIN
BEGIN TRAN
UPDATE Purchasing.Vendor
SET CreditRating = 1
WHERE BusinessEntityID = 1494;
UPDATE Purchasing.Vendor
SET CreditRating = 2
WHERE BusinessEntityID = 1492;
COMMIT TRAN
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

CREATE EVENT SESSION [Deadlock] ON SERVER
ADD EVENT sqlserver.lock_deadlock(
ACTION(sqlserver.database_name,sqlserver.plan_handle,sqlserver.sql_text)),
ADD EVENT sqlserver.xml_deadlock_report
ADD TARGET package0.event_file(SET filename=N'C:\Database\XE\Deadlock.xel')
--Ensure the file path exists and permissions are set or change the path.
WITH (STARTUP_STATE=ON)
GO

ALTER EVENT SESSION Deadlock
ON SERVER
STATE = START;

With this Extended Event (XE or XEvent) session created, when the deadlock scripts are executed the
deadlock graph with pertinent information from the winning and losing sessions involved in the deadlock
will be trapped to the output file at C:\Database\XE\Deadlock.xel. Having encountered a deadlock, I will
now run the next script to see what has been captured for the deadlock:

/* read the captured data */

SELECT TargetData AS DeadlockGraph
FROM
(SELECT CAST(event_data AS xml) AS TargetData
            FROM sys.fn_xe_file_target_read_file('C:\Database\XE\Deadlock*.xel',NULL,NULL, NULL)
                      )AS Data
WHERE TargetData.value('(event/@name)[1]', 'varchar(50)') = 'xml_deadlock_report';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Identifying Deadlocks with Extended Events
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
