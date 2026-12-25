/*
============================================================
Chapter 16: Dropping Indexes
Exercise 07: Dropping Indexes
============================================================
Objective:
You have determined that an index is no longer used and needs to be removed from the database.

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
DROP INDEX <table_or_view_name>.<index_name> [ ,...n ]

USE AdventureWorks2014;
GO
DROP INDEX UNI_TerminationReason
ON HumanResources.TerminationReason;
GO
;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Dropping Indexes
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
