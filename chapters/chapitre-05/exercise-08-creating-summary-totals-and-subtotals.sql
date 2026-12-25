/*
============================================================
Chapter 05: Creating Summary Totals and Subtotals
Exercise 08: Creating Summary Totals and Subtotals
============================================================
Objective:
You need to return a data set with the detail data as well as with the data summarized on each combination of columns specified in the GROUP BY clause.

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
SELECT  Shelf,
        LocationID,
SUM(Quantity) AS Total
FROM    Production.ProductInventory
WHERE   Shelf IN ('A','B')
AND     LocationID IN (10, 20)
GROUP BY CUBE(Shelf, LocationID);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating Summary Totals and Subtotals
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
