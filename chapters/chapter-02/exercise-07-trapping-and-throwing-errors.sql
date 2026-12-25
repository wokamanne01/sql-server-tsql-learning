/*
============================================================
Chapter 02: Trapping and Throwing Errors
Exercise 07: Trapping and Throwing Errors
============================================================
Objective:
You want better control over errors that occur during execution of a script such as that from Recipe 2-1. Specifically, you want to be able to ignore some errors while terminating the script’s execution in response to others.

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

Execute the batch file as follows:

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Trapping and Throwing Errors
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
