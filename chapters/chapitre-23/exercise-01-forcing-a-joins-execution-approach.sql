/*
============================================================
Chapter 23: Forcing a Join’s Execution Approach
Exercise 01: Forcing a Join’s Execution Approach
============================================================
Objective:
You are joining two tables. The optimizer has made a poor choice on the approach to take in executing the join. You want to override the optimizer and exert control over the mechanism used to perform the join.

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
SELECT  p.Name,
        r.ReviewerName,
        r.Rating
FROM    Production.Product p
        INNER JOIN Production.ProductReview r
            ON r.ProductID = p.ProductID;

SELECT  p.Name,
        r.ReviewerName,
        r.Rating
FROM    Production.Product p
        INNER HASH JOIN Production.ProductReview r
            ON r.ProductID = p.ProductID;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Forcing a Join’s Execution Approach
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
