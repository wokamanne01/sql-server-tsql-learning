/*
============================================================
Chapter 08: Updating a Single Row or Set of Rows
Exercise 09: Updating a Single Row or Set of Rows
============================================================
Objective:
You need to modify a set of columns in rows that already exist in a table.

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
UPDATE <table_or_view_name>
SET    column_name = {expression | DEFAULT | NULL} [ ,...n ]
WHERE  <search_condition>

SELECT  DiscountPct
FROM    Sales.SpecialOffer
WHERE   SpecialOfferID = 10 ;

UPDATE  Sales.SpecialOffer
SET     DiscountPct = 0.15
WHERE   SpecialOfferID = 10 ;

SELECT  DiscountPct
FROM    Sales.SpecialOffer
WHERE   SpecialOfferID = 10 ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Updating a Single Row or Set of Rows
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
