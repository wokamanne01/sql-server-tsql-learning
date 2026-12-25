/*
============================================================
Chapter 07: Calculating the Relative Position or Rank of a Value
Exercise 13: Calculating the Relative Position or Rank of a Value
============================================================
Objective:
You want to know the relative position and rank of a customer’s order by the total of the order in respect to the total of all of the customers’ orders.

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
SELECT CustomerID,
       TotalDue,
       CUME_DIST()
       OVER (PARTITION BY CustomerID
                 ORDER BY TotalDue) AS CumeDistOrderTotalDue,
       PERCENT_RANK()
       OVER (PARTITION BY CustomerID
                 ORDER BY TotalDue) AS PercentRankOrderTotalDue
FROM    Sales.SalesOrderHeader
WHERE   CustomerID IN (11439, 30116)
ORDER BY CustomerID, TotalDue;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Calculating the Relative Position or Rank of a Value
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
