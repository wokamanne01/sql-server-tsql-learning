/*
============================================================
Chapter 05: Creating Hierarchical Summaries
Exercise 07: Creating Hierarchical Summaries
============================================================
Objective:
You need to return a data set with the detail data as well as with subtotal rows and a grand total row based upon the GROUP BY clause.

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
SELECT  i.Shelf,
        p.Name,
SUM(i.Quantity) AS Total
FROM    Production.ProductInventory i
INNER JOIN Production.Product p
ON i.ProductID = p.ProductID
WHERE   i.Shelf IN ('A','B')
AND     p.Name LIKE 'Metal%'
GROUP BY ROLLUP(i.Shelf, p.Name);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating Hierarchical Summaries
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
