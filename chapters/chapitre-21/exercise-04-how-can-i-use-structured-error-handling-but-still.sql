/*
============================================================
Chapter 21: How Can I Use Structured Error Handling, but Still
Exercise 04: How Can I Use Structured Error Handling, but Still
============================================================
Objective:
You are required to write T-SQL statements that have structured error handling, but will also need to return the system- or user-defined error to ensure that the execution failures return the appropriate error message. Chapter 21 ■ Error Ha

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
USE tempdb;
GO

BEGIN TRY
   SELECT 1/0
END TRY
BEGIN CATCH
    PRINT 'In catch block.';
    THROW;
END CATCH;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
How Can I Use Structured Error Handling, but Still
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
