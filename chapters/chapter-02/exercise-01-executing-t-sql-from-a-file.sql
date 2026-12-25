/*
============================================================
Chapter 02: Executing T-SQL from a File
Exercise 01: Executing T-SQL from a File
============================================================
Objective:
You want to execute a script of T-SQL commands that you’ve stored in a file.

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
USE AdventureWorks2014;
GO

/* Drop constraint and table to allow for the script to be rerun at will. */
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

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Executing T-SQL from a File
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
