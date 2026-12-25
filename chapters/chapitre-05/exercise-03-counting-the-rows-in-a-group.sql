/*
============================================================
Chapter 05: Counting the Rows in a Group
Exercise 03: Counting the Rows in a Group
============================================================
Objective:
You want to see the number of rows for each value of a column—for instance, the number of products you have in inventory on each shelf for your first five shelves.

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
SELECT  TOP (5)
        Shelf,
        COUNT(ProductID) AS ProductCount,
        COUNT_BIG(ProductID) AS ProductCountBig
FROM    Production.ProductInventory
GROUP BY Shelf
ORDER BY Shelf;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Counting the Rows in a Group
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
