/*
============================================================
Chapter 17: Automatically Run a Stored Procedure at Start-Up
Exercise 08: Automatically Run a Stored Procedure at Start-Up
============================================================
Objective:
You want to execute some code every time a particular instance is started. For example, you might want to document start-up times or clear out work tables on each restart.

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

CREATE TABLE dbo.SQLStartupLog
       (
        SQLStartupLogID INT IDENTITY(1, 1)
                            NOT NULL
                            PRIMARY KEY,
        StartupDateTime DATETIME NOT NULL
       );

CREATE PROCEDURE dbo.INS_TrackSQLStartups
AS
       INSERT   dbo.SQLStartupLog
                (StartupDateTime)
       VALUES   (GETDATE());

EXEC sp_procoption @ProcName = 'INS_TrackSQLStartups',
    @OptionName = 'startup', @OptionValue = 'true';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Automatically Run a Stored Procedure at Start-Up
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
