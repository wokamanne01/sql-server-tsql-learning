/*
====================================================
CHAPTER 02 - T-SQL RECIPES
Exercise 01: Executing T-SQL from a File
====================================================

Objective: 
You want to execute a script of T-SQL commands that you’ve stored in a file.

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
Invoke your script via the sqlcmd utility. For example, say that you create a file named CreateColorTable.sql
having the following T-SQL statements:


USE AdventureWorks2014;
GO


/* Drop constraint and table to allow for the script to be rerun at will. * /
ALTER TABLE Production.Product
   DROP CONSTRAINT FK_Product_Color;
GO


DROP TABLE Production.ProdColor;
GO


CREATE TABLE Production.ProdColor (
   Color NVARCHAR(15),
   CONSTRAINT PK_ProdColor_Color
      PRIMARY KEY (Color)
);

INSERT INTO Production.ProdColor (Color)
   SELECT DISTINCT Color
   FROM Production.Product
   WHERE Color IS NOT NULL;
GO


ALTER TABLE Production.Product ADD
   CONSTRAINT FK_Product_Color
   FOREIGN KEY (Color)
   REFERENCES Production.ProdColor;


    You can execute this file of T-SQL statements by invoking sqlcmd as follows. Note that the invocation is
done over two lines. The caret character (^) indicates to the command interpreter that the second line is a
continuation of the first. If you enter the command as one long line that wraps, then omit the caret.


sqlcmd -e -S JONATHAN-T410\JG01 -i \a\CreateColorTable.sql ^
       -o \a\CreateColorTableOutput.txt

    The script will execute. You’ll find the output in the .txt file.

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
