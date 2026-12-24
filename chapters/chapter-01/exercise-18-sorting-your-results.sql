/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 18: Sorting Your Results
====================================================

Objective:
Sort query results using ORDER BY.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Sort product price history
-- by product name and end date

SELECT
    P.Name,
    H.EndDate,
    H.ListPrice
FROM Production.Product AS P
INNER JOIN Production.ProductListPriceHistory AS H
    ON P.ProductID = H.ProductID
ORDER BY
    P.Name,
    H.EndDate;
GO

-- Step 2: Sort by product name ascending
-- and list price descending

SELECT
    P.Name,
    H.EndDate,
    H.ListPrice
FROM Production.Product AS P
INNER JOIN Production.ProductListPriceHistory AS H
    ON P.ProductID = H.ProductID
ORDER BY
    P.Name ASC,
    H.ListPrice DESC;
GO

/*
====================================================
KEY CONCEPTS
====================================================

ORDER BY:
Sorts query results.

ASC:
Sorts in ascending order.

DESC:
Sorts in descending order.

INNER JOIN:
Combines matching rows from two tables.

IMPORTANT:

Without ORDER BY, SQL Server does not
guarantee the order of returned rows.

PROFESSIONAL APPLICATION:

- Financial reporting.
- Product price analysis.
- Business Intelligence.
- Data preparation.

VALIDATION:
Pending execution in SSMS.
====================================================
*/
