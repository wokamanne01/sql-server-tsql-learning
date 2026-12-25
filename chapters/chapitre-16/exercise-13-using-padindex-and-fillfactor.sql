/*
============================================================
Chapter 16: Using PADINDEX and FILLFACTOR
Exercise 13: Using PADINDEX and FILLFACTOR
============================================================
Objective:
You need to create an index that will help minimize page splits due to insert operations.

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
WITH (PADINDEX = { ON | OFF } FILLFACTOR = fillfactor)

USE AdventureWorks2014;
GO
DROP INDEX NI_TerminationReason_TerminationReason_DepartmentID
ON HumanResources.TerminationReason;
GO
CREATE NONCLUSTERED INDEX NI_TerminationReason_TerminationReason_DepartmentID
  ON HumanResources.TerminationReason (TerminationReason ASC, DepartmentID ASC)
  WITH (PAD_INDEX=ON, FILLFACTOR=70);
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Using PADINDEX and FILLFACTOR
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
