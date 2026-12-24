/*
CHAPTER 02 - EXERCISE 01: Executing T-SQL from a File
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You want to execute a script of T-SQL commands that you’ve stored in a file.

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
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

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
