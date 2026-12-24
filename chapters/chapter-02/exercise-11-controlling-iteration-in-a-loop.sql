/*
====================================================
CHAPTER 02 - T-SQL RECIPES
Exercise 11: Controlling Iteration in a Loop
====================================================

Objective:
You are writing a WHILE loop. Your logic requires that sometimes the loop is aborted completely, and that at other times a single iteration of the loop is terminated early while still allowing subsequent iterations to take place. Chapter 2 ■ Elementary Programming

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
Issue a BREAK statement when you want to terminate execution of a loop with no further iterations.
For example, the following is an example of BREAK in action so as to prevent an infinite loop:


WHILE (1=1)
BEGIN
   PRINT 'Endless While, because 1 always equals 1.';
   IF 1=1
      BEGIN
         PRINT 'But we won''t let the endless loop happen!';
         BREAK; --Because this BREAK statement terminates the loop.
      END;
END;


      If you just want to terminate a single iteration early, then issue the CONTINUE statement as in this next
example:


DECLARE @n int = 1;
WHILE @n = 1
BEGIN
   SET @n = @n + 1;
   IF @n > 1
      CONTINUE;
   PRINT 'You will never see this message.';
END;


    This is a contrived example in which the PRINT statement is never executed.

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
