/*
============================================================
Chapter 04: Finding Rows in Common Between Two Row Sets
Exercise 13: Finding Rows in Common Between Two Row Sets
============================================================
Objective:
You have two queries. You want to discover which rows are returned by both. For example, you wish to find products that have incurred both good and poor reviews.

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
SELECT  PR1.ProductID
FROM    Production.ProductReview PR1
WHERE   PR1.Rating >= 4
INTERSECT
SELECT  PR1.ProductID
FROM    Production.ProductReview PR1
WHERE   PR1.Rating <= 2;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Finding Rows in Common Between Two Row Sets
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
