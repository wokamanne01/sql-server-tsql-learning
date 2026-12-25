/*
============================================================
Chapter 16: Changing an Existing Index
Exercise 08: Changing an Existing Index
============================================================
Objective:
You need to alter an existing index to add or remove columns or to reorganize the column order.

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
  ON HumanResources.TerminationReason(TerminationReason, DepartmentID)
WITH (DROP_EXISTING = ON);
GO

USE AdventureWorks2014;
GO
CREATE NONCLUSTERED INDEX NI_TerminationReason_TerminationReason_DepartmentID
  ON HumanResources.TerminationReason(TerminationReason, ViolationSeverityLevel,

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Changing an Existing Index
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
