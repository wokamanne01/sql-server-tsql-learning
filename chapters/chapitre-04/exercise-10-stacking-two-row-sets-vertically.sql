/*
============================================================
Chapter 04: Stacking Two Row Sets Vertically
Exercise 10: Stacking Two Row Sets Vertically
============================================================
Objective:
You are querying the same data from two different sources. You wish to combine the two sets of results. For example, you wish to combine current with historical sales quotas.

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
        GETDATE() QuotaDate,
        SalesQuota
FROM    Sales.SalesPerson
WHERE   SalesQuota > 0
UNION ALL
SELECT  BusinessEntityID,
        QuotaDate,
        SalesQuota
FROM    Sales.SalesPersonQuotaHistory
WHERE   SalesQuota > 0
ORDER BY BusinessEntityID DESC,
        QuotaDate DESC;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Stacking Two Row Sets Vertically
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
