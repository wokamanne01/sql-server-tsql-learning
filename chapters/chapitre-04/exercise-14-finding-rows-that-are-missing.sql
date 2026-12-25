/*
============================================================
Chapter 04: Finding Rows that Are Missing
Exercise 14: Finding Rows that Are Missing
============================================================
Objective:
You want to find rows in one table or result set that have no corresponding rows in another. For example, you want to find all products in the Product table with no corresponding special offers.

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
SELECT  ProductID
FROM    Production.Product
EXCEPT
SELECT  ProductID
FROM    Sales.SpecialOfferProduct;

If you want to see more than just a list of ID numbers, you can write a query involving NOT EXISTS and a
correlated subquery. For example:

SELECT  P.ProductID,
        P.Name
FROM    Production.Product P
WHERE   NOT EXISTS ( SELECT *
                     FROM   Sales.SpecialOfferProduct SOP
                     WHERE  SOP.ProductID = P.ProductID );

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Finding Rows that Are Missing
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
