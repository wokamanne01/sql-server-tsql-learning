/*
============================================================
Chapter 16: Disabling an Index
Exercise 06: Disabling an Index
============================================================
Objective:
You have had a disk error and would like to defer the creation of an index affected by the error.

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
ALTER INDEX index_name ON
table_or_view_name DISABLE

USE AdventureWorks2014;
GO
ALTER INDEX UNI_TerminationReason
  ON HumanResources.TerminationReason DISABLE;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Disabling an Index
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
