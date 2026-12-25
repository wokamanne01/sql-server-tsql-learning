/*
============================================================
Chapter 08: Updating While Using a Second Table as the Data
Exercise 10: Updating While Using a Second Table as the Data
============================================================
Objective:
You need to update rows in a table, but either your filter condition requires a second table or you need to use data from a second table as the source of your update.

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
UPDATE <table_or_view_name | table_or_view_alias>
SET    column_name = {expression | DEFAULT | NULL} [ ,...n ]
FROM   <table_source>
WHERE  <search_condition>

UPDATE  c
SET     Quantity = 2,
        ModifiedDate = GETDATE()
FROM    Sales.ShoppingCartItem c
        INNER JOIN Production.Product p
            ON c.ProductID = p.ProductID
WHERE   p.Name = 'Full-Finger Gloves, M '
AND     c.Quantity > 2 ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Updating While Using a Second Table as the Data
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
