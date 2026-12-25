/*
============================================================
Chapter 04: Querying Many-to-Many Relationships
Exercise 02: Querying Many-to-Many Relationships
============================================================
Objective:
You have a many-to-many relationship with two detail tables on either side of an intersection table. You want to resolve the relationship across all three tables.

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
        s.DiscountPct
FROM    Sales.SpecialOffer s
        INNER JOIN Sales.SpecialOfferProduct o
            ON s.SpecialOfferID = o.SpecialOfferID
        INNER JOIN Production.Product p
            ON o.ProductID = p.ProductID
WHERE   p.Name = 'All-Purpose Bike Stand';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Querying Many-to-Many Relationships
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
