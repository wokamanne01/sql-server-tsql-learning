/*
============================================================
Chapter 15: Removing Partition Functions and Schemes
Exercise 13: Removing Partition Functions and Schemes
============================================================
Objective:
You are no longer using a specific partition function or scheme, and you want to remove it from the database.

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
DROP TABLE dbo.WebSiteHits;
DROP TABLE dbo.WebSiteHitsHistory;
DROP PARTITION SCHEME HitDateRangeScheme;
DROP PARTITION FUNCTION HitsDateRange;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Removing Partition Functions and Schemes
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
