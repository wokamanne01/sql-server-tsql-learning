/*
============================================================
Chapter 05: Computing an Aggregation
Exercise 01: Computing an Aggregation
============================================================
Objective:
You want to perform several aggregations on the ratings of your products.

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
SELECT  MIN(Rating)     Rating_Min,
        MAX(Rating)     Rating_Max,
        SUM(Rating)     Rating_Sum,
        AVG(Rating)     Rating_Avg
FROM    Production.ProductReview;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Computing an Aggregation
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
