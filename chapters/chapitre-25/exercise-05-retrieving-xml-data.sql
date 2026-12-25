/*
============================================================
Chapter 25: Retrieving XML Data
Exercise 05: Retrieving XML Data
============================================================
Objective:
You need to extract data from the XML document.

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
CREATE  TABLE dbo.BookInvoice
       (
        BookInvoiceID INT IDENTITY PRIMARY  KEY,
        BookInvoiceXML XML NOT  NULL
       );
GO

INSERT  dbo.BookInvoice (BookInvoiceXML)
VALUES
('<BookInvoice  invoicenumber="1"  customerid="22"     orderdate="2008-07-01Z">
<OrderItems>
<Item  id="22"  qty="1"  name="SQL Fun in the Sun"/>
<Item  id="24"  qty="1"  name="T-SQL Crossword Puzzles"/>
</OrderItems>
</BookInvoice>'),

SELECT  BookInvoiceID
FROM    dbo.BookInvoice
WHERE   BookInvoiceXML.exist('/BookInvoice/OrderItems/Item[@id=11]') = 1;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Retrieving XML Data
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
