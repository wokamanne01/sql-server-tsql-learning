/*
============================================================
Chapter 16: Creating an Index on Multiple Columns
Exercise 03: Creating an Index on Multiple Columns
============================================================
Objective:
You need to create a composite index to support queries that utilize multiple columns in a search predicate or result set.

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
CREATE NONCLUSTERED INDEX NI_TerminationReason_TerminationReason_DepartmentID
  ON HumanResources.TerminationReason(TerminationReason, DepartmentID);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating an Index on Multiple Columns
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
