/*
============================================================
Chapter 15: Locating Data in a Partition
Exercise 02: Locating Data in a Partition
============================================================
Objective:
You want to ensure that data is being stored in the expected partitions.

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
INSERT  dbo.WebSiteHits (WebSitePage, HitDate)
VALUES  ('Home Page', '2007-10-22T00:00:00'),
        ('Home Page', '2006-10-02T00:00:00'),

SELECT  WebSitePage,
        HitDate,
        $PARTITION.HitsDateRange (HitDate) AS [Partition]
FROM    dbo.WebSiteHits;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Locating Data in a Partition
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
