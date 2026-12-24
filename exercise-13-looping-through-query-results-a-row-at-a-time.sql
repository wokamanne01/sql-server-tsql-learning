/*
CHAPTER 02 - EXERCISE 13: Looping through Query Results a Row at a Time
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You need to implement row-by-row processing in your application. You don’t want to fire off a single UPDATE or SELECT statement and let the database engine do the work. Instead, you want to “touch” each row and process it individually.

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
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
  spid   ecid status           loginame               ...
------ ------ --------         ---------------------- ...
    10      0 sleeping         sa                     ...
...
Spid #:         52
  spid   ecid status           loginame               ...
------ ------ ---------        ---------------------- ...
    52      0 runnable         Jonathan-T410\Jonathan ...

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
