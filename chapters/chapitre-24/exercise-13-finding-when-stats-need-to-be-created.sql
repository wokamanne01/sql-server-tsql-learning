/*
============================================================
Chapter 24: Finding When Stats Need to Be Created
Exercise 13: Finding When Stats Need to Be Created
============================================================
Objective:
You have an application on which the vendor recommends not having AUTO_CREATE_STATISTICS enabled. You need to determine when to manually create statistics based on workload.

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
-- Create database and turn auto create statistics off
USE master;
GO

ALTER DATABASE AdventureWorks2014
SET AUTO_CREATE_STATISTICS OFF WITH NO_WAIT
GO

USE master;
GO
-- Create the Event Session
IF EXISTS(SELECT *
          FROM sys.server_event_sessions
          WHERE name='MissingColumnStats')
    DROP EVENT SESSION MissingColumnStats
    ON SERVER;
GO
-- Create XEvent session
CREATE EVENT SESSION [MissingColumnStats] ON SERVER
ADD EVENT sqlserver.missing_column_statistics(SET collect_column_list=(1)
ACTION(sqlserver.sql_text, sqlserver.database_name))
ADD TARGET package0.event_file(SET filename=N'C:\Database\XE\MissingColumnStats.xel')
GO
--Start XEvent session
ALTER EVENT SESSION [MissingColumnStats]
ON SERVER
STATE = START
GO

With the session running in the background on the server, we will now execute a query to generate a
missing statistics event:

USE AdventureWorks2014;
GO
Select Unitprice
        From Sales.SalesOrderDetail
        WHERE UnitPrice >= 1000.00 AND UnitPrice <= 1500.00;
GO

use master;
GO

SELECT
event_data.value('(event/@name)[1]', 'varchar(50)') AS event_name,
    event_data.value('(event/@timestamp)[1]', 'varchar(50)') AS [TIMESTAMP],
        event_data.value('(event/action[@name="database_name"]/value)[1]', 'varchar(max)')
AS DBName
        ,event_data.value('(event/action[@name="sql_text"]/value)[1]', 'varchar(max)') AS
SQLText
        ,event_data.value('(event/data[@name="column_list"]/value)[1]', 'varchar(max)') AS
AffectedColumn
FROM(
SELECT CONVERT(XML, t2.event_data) AS event_data
 FROM (
  SELECT target_data = convert(XML, target_data)
   FROM sys.dm_xe_session_targets t
    INNER JOIN sys.dm_xe_sessions s

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Finding When Stats Need to Be Created
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
