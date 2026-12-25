/*
============================================================
Chapter 15: Adding a Partition
Exercise 03: Adding a Partition
============================================================
Objective:
You’re into the last year that your partition scheme covers, so you need to add partitions.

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
ALTER PARTITION SCHEME HitDateRangeScheme NEXT USED [PRIMARY];
GO

ALTER PARTITION FUNCTION HitsDateRange () SPLIT RANGE ('2009-01-01T00:00:00');
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Adding a Partition
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
