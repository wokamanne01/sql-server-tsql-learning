/*
============================================================
Chapter 04: Introducing New Columns
Exercise 07: Introducing New Columns
============================================================
Objective:
You are writing a query that returns an expression, and you seem to be stuck repeating the expression in multiple clauses of the query. You’d prefer to state the computation just one time. ■■Note Thanks to Brad Schulz for graciously allowin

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
SELECT
   DATENAME(MONTH,
      DATEADD(MONTH,
         DATEDIFF(MONTH,'19000101',OrderDate),
         '19000101')
   ) AS Mth,
   SUM(TotalDue) AS Total
FROM Sales.SalesOrderHeader
WHERE OrderDate>='20120101'
  AND OrderDate<'20140101'
GROUP BY DATEADD(MONTH,
            DATEDIFF(MONTH,'19000101',OrderDate),
            '19000101')
ORDER BY DATEADD(MONTH,
            DATEDIFF(MONTH,'19000101',OrderDate),
            '19000101');

SELECT DATENAME(MONTH,FirstDayOfMth) AS Mth,
       SUM(TotalDue) AS Total
FROM Sales.SalesOrderHeader
CROSS APPLY (
   SELECT DATEADD(MONTH,
             DATEDIFF(MONTH,'19000101',OrderDate),
             '19000101') AS FirstDayOfMth
   ) F_Mth
where OrderDate>='20120101'
  and OrderDate<'20140101'
group by FirstDayOfMth
order by FirstDayOfMth

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Introducing New Columns
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
