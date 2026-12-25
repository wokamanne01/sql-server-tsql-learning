/*
============================================================
Chapter 16: Using an Index INCLUDE
Exercise 12: Using an Index INCLUDE
============================================================
Objective:
You need to provide a covering index for a query that requires the use of several non-key columns.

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
CREATE NONCLUSTERED INDEX index_name
ON table_or_view_name ( column [ ASC | DESC ] [ ,...n ] ) INCLUDE ( column [ ,... n ] )

USE AdventureWorks2014;
GO
ALTER TABLE HumanResources.TerminationReason
  ADD LegalDescription varchar(max);
Go
DROP INDEX HumanResources.TerminationReason.NI_TerminationReason_TerminationReason_
DepartmentID;
Go
CREATE NONCLUSTERED INDEX NI_TerminationReason_TerminationReason_DepartmentID
  ON HumanResources.TerminationReason (TerminationReason, DepartmentID)
  INCLUDE (LegalDescription);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Using an Index INCLUDE
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
