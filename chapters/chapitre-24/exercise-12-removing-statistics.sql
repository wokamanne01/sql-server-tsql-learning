/*
============================================================
Chapter 24: Removing Statistics
Exercise 12: Removing Statistics
============================================================
Objective:
You have finished a cycle in your benchmarking and want to remove statistics that were created during that cycle.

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
DROP STATISTICS table.statistics_name | view.statistics_name [ ,...n ]

USE AdventureWorks2014;
GO
DROP STATISTICS Sales.SalesOrderDetail.Stats_SalesOrderDetail_UnitPrice_Filtered;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Removing Statistics
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
