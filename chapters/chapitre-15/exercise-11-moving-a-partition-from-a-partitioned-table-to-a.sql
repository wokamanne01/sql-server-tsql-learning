/*
============================================================
Chapter 15: Moving a Partition from a Partitioned Table to a
Exercise 11: Moving a Partition from a Partitioned Table to a
============================================================
Objective:
You want to move all of the data in a partition of a partitioned table to a nonpartitioned table.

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
ALTER TABLE dbo.WebSiteHits SWITCH PARTITION 1 TO dbo.WebSiteHitsImport;
GO

-- see the data
SELECT  WebSiteHitId,
        WebSitePage,
        HitDate,
        $PARTITION.HitsDateRange(HitDate) Partition
FROM    dbo.WebSiteHits;
SELECT  WebSiteHitId,
        WebSitePage,
        HitDate,
        $PARTITION.HitsDateRange(HitDate) Partition
FROM    dbo.WebSiteHitsImport;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Moving a Partition from a Partitioned Table to a
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
