/*
============================================================
Chapter 08: Deleting Rows
Exercise 13: Deleting Rows
============================================================
Objective:
You need to remove one or more rows from a table.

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
SELECT *
INTO   Production.Example_ProductProductPhoto
FROM   Production.ProductProductPhoto ;

DELETE Production.Example_ProductProductPhoto ;

-- Repopulate the Example_ProductProductPhoto table
INSERT  Production.Example_ProductProductPhoto
SELECT  *
FROM    Production.ProductProductPhoto ;

DELETE  Production.Example_ProductProductPhoto
WHERE   ProductID NOT IN (SELECT    ProductID
                          FROM      Production.Product) ;

DELETE
FROM    ppp
FROM    Production.Example_ProductProductPhoto ppp
        LEFT OUTER JOIN Production.Product p
            ON ppp.ProductID = p.ProductID
WHERE   p.ProductID IS NULL ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Deleting Rows
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
