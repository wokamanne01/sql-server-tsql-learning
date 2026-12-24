/*
CHAPTER 02 - EXERCISE 07: Trapping and Throwing Errors
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You want better control over errors that occur during execution of a script such as that from Recipe 2-1. Specifically, you want to be able to ignore some errors while terminating the script’s execution in response to others.

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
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

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
