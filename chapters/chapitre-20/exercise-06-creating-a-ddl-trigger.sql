/*
============================================================
Chapter 20: Creating a DDL Trigger
Exercise 06: Creating a DDL Trigger
============================================================
Objective:
You are testing index changes in a system and want to log any such changes so that you can correlate the index change with performance data that you are capturing on the server.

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
CREATE TRIGGER trigger_name
ON { ALL SERVER | DATABASE }
[ WITH <ddl_trigger_option> [ ...,n ] ]
FOR { event_type | event_group } [ ,...n ]
AS { sql_statement [ ...n ]}

USE AdventureWorks2014;
GO

CREATE TABLE dbo.DDLAudit
              (
              EventData XML NOT NULL,
              AttemptDate DATETIME NOT NULL
                          DEFAULT GETDATE(),
              DBUser sysname NOT NULL
              ) ;
GO

CREATE TRIGGER db_trg_INDEXChanges ON DATABASE
       FOR CREATE_INDEX, ALTER_INDEX, DROP_INDEX
AS
       SET NOCOUNT ON ;
       INSERT INTO dbo.DDLAudit
                (EventData, DBUser)
       VALUES   (EVENTDATA(), USER) ;
GO

CREATE NONCLUSTERED INDEX ni_DDLAudit_DBUser
        ON dbo.DDLAudit(DBUser) ;
GO

SELECT  EventData
FROM    dbo.DDLAudit

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a DDL Trigger
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
