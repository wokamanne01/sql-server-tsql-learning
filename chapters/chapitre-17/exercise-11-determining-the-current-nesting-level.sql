/*
============================================================
Chapter 17: Determining the Current Nesting Level
Exercise 11: Determining the Current Nesting Level
============================================================
Objective:
You are developing a stored procedure that invokes itself, or a set of procedures that invoke each other. You want to detect programmatically how deeply nested you are in the call stack. Chapter 17 ■ Stored Procedures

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
Execute a query to retrieve the @@NESTLEVEL value. This value begins at zero and is incremented by one for
each procedure call. The following are two CREATE PROCEDURE statements to set up the solution example:

-- First procedure
CREATE PROCEDURE dbo.QuickAndDirty
AS
SELECT @@NESTLEVEL;
GO
-- Second procedure
CREATE PROCEDURE dbo.Call_QuickAndDirty
AS
SELECT @@NESTLEVEL
EXEC dbo.QuickAndDirty;
GO

SELECT @@NESTLEVEL;
EXEC dbo.Call_QuickAndDirty;

-----------

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Determining the Current Nesting Level
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
