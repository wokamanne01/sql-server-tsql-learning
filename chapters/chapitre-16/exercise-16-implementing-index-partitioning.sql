/*
============================================================
Chapter 16: Implementing Index Partitioning
Exercise 16: Implementing Index Partitioning
============================================================
Objective:
You have a partitioned table that is being queried. The indexes on this table are touching each partition and are performing less than optimally. You need to optimize the index performance. Chapter 16 ■ Managing Indexes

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
Use AdventureWorks2014;
GO
CREATE NONCLUSTERED INDEX NI_WebSiteHits_WebSitePage
  ON Sales.WebSiteHits (WebSitePage)
  ON [HitDateRangeScheme] (HitDate);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Implementing Index Partitioning
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
