/*
============================================================
Chapter 13: Validating Data as It Is Entered into a Column
Exercise 14: Validating Data as It Is Entered into a Column
============================================================
Objective:
You need to ensure that data entered into a column follows specific business rules. For example, the date in an EndingDate column must occur after the date in the StartingDate column.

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
CREATE TABLE dbo.BooksRead (
  ISBN      VARCHAR(20),
  StartDate DATETIME NOT NULL,
  EndDate   DATETIME NULL,
  CONSTRAINT CK_BooksRead_EndDate CHECK (EndDate > StartDate));

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Validating Data as It Is Entered into a Column
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
