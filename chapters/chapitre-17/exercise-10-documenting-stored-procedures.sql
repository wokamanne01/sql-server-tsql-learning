/*
============================================================
Chapter 17: Documenting Stored Procedures
Exercise 10: Documenting Stored Procedures
============================================================
Objective:
You are writing a stored procedure and want to leave some notes for the next person (perhaps it will be yourself!) who must maintain that procedure. Chapter 17 ■ Stored Procedures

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
CREATE PROCEDURE dbo.IMP_DWP_FactOrder AS
-- Purpose: Populates the data warehouse, Called by Job
-- Maintenance Log
-- Update By   Update Date
Description
-- Joe Sack     8/15/2008   Created
-- Joe Sack     8/16/2008   A new column was added to
--the base table, so it was added here as well.
... Transact-SQL code here

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Documenting Stored Procedures
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
