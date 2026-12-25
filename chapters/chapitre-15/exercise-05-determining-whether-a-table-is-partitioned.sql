/*
============================================================
Chapter 15: Determining Whether a Table Is Partitioned
Exercise 05: Determining Whether a Table Is Partitioned
============================================================
Objective:
You need to determine whether a table is partitioned.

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
SELECT  p.partition_id,
        p.object_id,
        p.partition_number
FROM    sys.partitions AS p
WHERE   p.partition_id IS NOT NULL
AND     p.object_id = OBJECT_ID('dbo.WebSiteHits');

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Determining Whether a Table Is Partitioned
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
