/*
============================================================
Chapter 21: How Can I Implement Structured Error Handling in
Exercise 03: How Can I Implement Structured Error Handling in
============================================================
Objective:
You are required to write T-SQL statements that have structured error handling so that the application will not incur a runtime error.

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
 SELECT 1/0  --This will raise a divide by zero error if not handled
END TRY
BEGIN CATCH
END CATCH;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
How Can I Implement Structured Error Handling in
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
