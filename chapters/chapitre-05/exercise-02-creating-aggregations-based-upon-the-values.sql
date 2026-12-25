/*
============================================================
Chapter 05: Creating Aggregations Based upon the Values
Exercise 02: Creating Aggregations Based upon the Values
============================================================
Objective:
You want to aggregate one or more columns, with the aggregations applied to a set of columns whenever the data in those columns change. For example, for each order, you want to see the number of line items, as well as the average, minimum, 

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
SELECT  TOP (10)
        SalesOrderID,
        SUM(LineTotal)      AS OrderTotal,
        MIN(LineTotal)      AS MinLine,
        MAX(LineTotal)      AS MaxLine,
        AVG(LineTotal)      AS AvgLine,
        COUNT(LineTotal)    AS CountLine
FROM    [Sales].[SalesOrderDetail]
GROUP BY SalesOrderID
ORDER BY SalesOrderID;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating Aggregations Based upon the Values
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
