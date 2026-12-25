/*
============================================================
Chapter 16: Defining Index Column Sort Direction
Exercise 04: Defining Index Column Sort Direction
============================================================
Objective:
You need to create an index to support the sort order expected by the application and business requirements.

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
ALTER TABLE HumanResources.TerminationReason
ADD ViolationSeverityLevel smallint;
GO
CREATE NONCLUSTERED INDEX NI_TerminationReason_ViolationSeverityLevel
  ON HumanResources.TerminationReason (ViolationSeverityLevel DESC);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Defining Index Column Sort Direction
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
