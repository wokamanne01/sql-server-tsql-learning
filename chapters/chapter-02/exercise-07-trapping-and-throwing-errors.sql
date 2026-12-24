/*
====================================================
CHAPTER 02 - T-SQL RECIPES
Exercise 07: Trapping and Throwing Errors
====================================================

Objective:
You want better control over errors that occur during execution of a script such as that from Recipe 2-1. Specifically, you want to be able to ignore some errors while terminating the script’s execution in response to others.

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
Place any statements that might fail inside a TRY...CATCH block. Use the CATCH side of that block to trap any
errors. Issue THROW statements as needed to terminate the script’s execution.
    Following is a variation of the script from Recipe 2-1 that’s been designed specifically to fail in order to
demonstrate how to trap and throw errors:


USE AdventureWorks2014;
GO


BEGIN TRY
   ALTER TABLE Production.Product
      DROP CONSTRAINT FK_Trap_Color;
END TRY
BEGIN CATCH
   PRINT 'Ignore this failure.';
END CATCH;
GO
BEGIN TRY
   DROP TABLE Production.TrapColor;
END TRY
BEGIN CATCH
   PRINT 'Ignore this failure.';
END CATCH;
GO

CREATE TABLE Production.TrapColor (
   Color NVARCHAR(15),
   CONSTRAINT PK_TrapColor_Color
      PRIMARY KEY (Color)
);
GO


BEGIN TRY
   INSERT INTO Production.TrapColor (Color)
      SELECT DISTINCT Color
      FROM Production.Product;
END TRY
BEGIN CATCH
   PRINT 'Fail!';
   DROP TABLE Production.TrapColor;
   THROW;
END CATCH;
GO


ALTER TABLE Production.Product ADD
   CONSTRAINT FK_Trap_Color
   FOREIGN KEY (Color)
   REFERENCES Production.TrapColor;


    Place this script into a file named TrapExample.sql. Then write a batch file as follows, naming it
TrapExample.bat. Note the use of the -b option to sqlcmd.


echo off
sqlcmd -e -S JONATHAN-T410\JG01 -i \a\TrapExample.sql ^
       -b -o \a\TrapExampleOutput.lis
if errorlevel 1 goto script_failure
echo "Script Succeeded?"
exit
:script_failure
echo "Script Failed!"


    Execute the batch file as follows:


C:\a>TrapExample


   And your results should appear as:



C:\a>echo off
"Script Failed!"



    The script has failed, and the failure has been detected at the Windows command prompt.

Chapter 2 ■ Elementary Programming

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
