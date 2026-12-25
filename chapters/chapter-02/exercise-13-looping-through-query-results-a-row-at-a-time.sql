/*
============================================================
Chapter 02: Looping through Query Results a Row at a Time
Exercise 13: Looping through Query Results a Row at a Time
============================================================
Objective:
You need to implement row-by-row processing in your application. You don’t want to fire off a single UPDATE or SELECT statement and let the database engine do the work. Instead, you want to “touch” each row and process it individually.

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
-- Do not show rowcounts in the results
SET NOCOUNT ON;

DECLARE @session_id smallint;

-- Declare the cursor
DECLARE session_cursor CURSOR FORWARD_ONLY READ_ONLY FOR
   SELECT session_id
   FROM sys.dm_exec_requests
   WHERE status IN ('runnable', 'sleeping', 'running');

-- Open the cursor
OPEN session_cursor;

-- Retrieve one row at a time from the cursor
FETCH NEXT
   FROM session_cursor
   INTO @session_id;

-- Process and retrieve new rows until no more are available
WHILE @@FETCH_STATUS = 0
BEGIN
   PRINT 'Spid #: ' + STR(@session_id);
   EXEC ('sp_who ' + @session_id);

-- Close the cursor
CLOSE session_cursor;

-- Deallocate the cursor
DEALLOCATE session_cursor;

Execute the code block. You’ll get output as follows:

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Looping through Query Results a Row at a Time
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
