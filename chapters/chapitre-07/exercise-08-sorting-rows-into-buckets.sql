/*
============================================================
Chapter 07: Sorting Rows into Buckets
Exercise 08: Sorting Rows into Buckets
============================================================
Objective:
You want to split your salespeople up into four groups based upon their sales quotas.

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
SELECT  BusinessEntityID,
        QuotaDate,
        SalesQuota,
        NTILE(4) OVER (ORDER BY SalesQuota DESC) AS [NTILE]
FROM    Sales.SalesPersonQuotaHistory
WHERE   SalesQuota BETWEEN 266000.00 AND 319000.00;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Sorting Rows into Buckets
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
