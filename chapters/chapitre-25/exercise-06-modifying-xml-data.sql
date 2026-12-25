/*
============================================================
Chapter 25: Modifying XML Data
Exercise 06: Modifying XML Data
============================================================
Objective:
You want to modify data stored in a column with the XML data type.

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
SELECT BookInvoiceXML
FROM dbo.BookInvoice
WHERE BookInvoiceID = 2;

UPDATE dbo.BookInvoice
SET BookInvoiceXML.modify
('insert <Item id="920" qty="l" name="SQL Server 2014 Transact-SOL Recipes"/>
into (/BookInvoice/OrderItems)[1]')
WHERE BookInvoiceID = 2;

SELECT BookInvoiceXML
FROM dbo.BookInvoice
WHERE BookInvoiceID = 2;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Modifying XML Data
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
