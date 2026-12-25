/*
============================================================
Chapter 02: Controlling Iteration in a Loop
Exercise 11: Controlling Iteration in a Loop
============================================================
Objective:
You are writing a WHILE loop. Your logic requires that sometimes the loop is aborted completely, and that at other times a single iteration of the loop is terminated early while still allowing subsequent iterations to take place. Chapter 2 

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

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Controlling Iteration in a Loop
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
