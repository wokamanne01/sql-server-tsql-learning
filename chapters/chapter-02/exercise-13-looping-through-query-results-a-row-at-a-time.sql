/*
====================================================
CHAPTER 02 - T-SQL RECIPES
Exercise 13: Looping through Query Results a Row at a Time
====================================================

Objective:
You need to implement row-by-row processing in your application. You don’t want to fire off a single UPDATE or SELECT statement and let the database engine do the work. Instead, you want to “touch” each row and process it individually.

Environment:
SQL Server 2022 Express Edition
Database: Verify prerequisites for this recipe

Author: Anne WOKAM
Status: Pending validation
Implementation: Reference-only - requires implementation and testing
====================================================
*/

-- Step 1: Review prerequisites and prepare an isolated test database.
-- Step 2: Adapt the example below before executing.
-- No modifying SQL has been enabled automatically.

/*
====================================================
REFERENCE EXCERPT - NOT EXECUTABLE AS-IS
====================================================
Implement cursor-based processing. A T-SQL cursor allows you to write row-by-row processing into your
application, thus giving you full control over exactly what is done.


■■Caution    Cursors can eat up instance memory, reduce concurrency, decrease network bandwidth, lock
resources, and often require an excessive amount of code compared to a set-based alternative. Think carefully
about whether you can avoid the need for a cursor by taking a set-based approach to the problem at hand.


    Although we recommend avoiding cursors whenever possible, using cursors for ad hoc, periodic
database administration information gathering, as demonstrated in this next example, is usually perfectly
justified.
    The following code block demonstrates a cursor that loops through each session ID currently active
on the SQL Server instance. The block executes SP_WHO on each session to see each session’s logged-in user
name and other data.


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


   FETCH NEXT
      FROM session_cursor
      INTO @session_id;
END;


-- Close the cursor
CLOSE session_cursor;


-- Deallocate the cursor
DEALLOCATE session_cursor;


    Execute the code block. You’ll get output as follows:


Spid #:         10
  spid   ecid status   

====================================================
EXPECTED RESULT
====================================================
Confirm the outcome described by the exercise.
Do not assume example output matches your environment.

====================================================
KEY CONCEPTS
====================================================
Review the T-SQL constructs used in the reference.

====================================================
VALIDATION
====================================================
Pending execution in SSMS.
Do not mark as completed before testing.
====================================================
*/
