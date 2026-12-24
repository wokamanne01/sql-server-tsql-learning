/*
CHAPTER 02 - EXERCISE 11: Controlling Iteration in a Loop
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You are writing a WHILE loop. Your logic requires that sometimes the loop is aborted completely, and that at other times a single iteration of the loop is terminated early while still allowing subsequent iterations to take place. Chapter 2 ■ Elementary Programming

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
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

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
