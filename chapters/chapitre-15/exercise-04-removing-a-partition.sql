/*
============================================================
Chapter 15: Removing a Partition
Exercise 04: Removing a Partition
============================================================
Objective:
You need to remove a partition and move the data in that partition into another partition.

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
ALTER PARTITION FUNCTION HitsDateRange () MERGE RANGE ('2007-01-01T00:00:00');
GO

SELECT  WebSitePage,
        HitDate,
        $PARTITION.HitsDateRange(HitDate) Partition
FROM    dbo.WebSiteHits;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Removing a Partition
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
