/*
============================================================
Chapter 05: Performing Aggregations against Unique Values Only
Exercise 06: Performing Aggregations against Unique Values Only
============================================================
Objective:
You need to know the quantity of unique values per date.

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
SELECT  [RateChangeDate],
        COUNT([Rate]) AS [Count],
        COUNT(DISTINCT Rate) AS [DistinctCount]
FROM    [HumanResources].[EmployeePayHistory]
WHERE   RateChangeDate >= '2008-12-01'
        AND RateChangeDate < '2008-12-10'
GROUP BY RateChangeDate;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Performing Aggregations against Unique Values Only
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
