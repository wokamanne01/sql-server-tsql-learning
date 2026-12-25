/*
============================================================
Chapter 20: Creating a Logon Trigger
Exercise 07: Creating a Logon Trigger
============================================================
Objective:
You want to restrict the times at which certain users can log in to your database server. If an attempt is made to log in during incorrect hours, you want to log that attempt to an audit table.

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
CREATE LOGIN nightworker WITH PASSWORD = 'pass@word1' ;
GO

CREATE DATABASE ExampleAuditDB ;
GO
USE ExampleAuditDB ;
GO
CREATE TABLE dbo.RestrictedLogonAttempt
       (
        LoginName SYSNAME NOT NULL,
        AttemptDate DATETIME NOT NULL
       ) ;
GO

USE master ;
GO
CREATE TRIGGER trg_logon_attempt ON ALL SERVER
 WITH EXECUTE AS 'sa'
       FOR LOGON
AS
       BEGIN
             IF ORIGINAL_LOGIN() = 'nightworker'
                AND DATEPART(hh, GETDATE()) BETWEEN 7 AND 18
                BEGIN
                      ROLLBACK ;
                      INSERT    ExampleAuditDB.dbo.RestrictedLogonAttempt
                                (LoginName, AttemptDate)
                      VALUES    (ORIGINAL_LOGIN(), GETDATE()) ;
                END
       END
GO

SELECT  LoginName, AttemptDate
FROM    ExampleAuditDB.dbo.RestrictedLogonAttempt;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a Logon Trigger
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
