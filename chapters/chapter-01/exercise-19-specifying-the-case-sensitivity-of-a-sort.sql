/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 19: Specifying the Case-Sensitivity of a Sort
====================================================

Objective:
Control how text values are sorted using
a specific SQL Server collation.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Sort product names using binary collation

SELECT
    P.Name,
    H.EndDate,
    H.ListPrice
FROM Production.Product AS P
INNER JOIN Production.ProductListPriceHistory AS H
    ON P.ProductID = H.ProductID
ORDER BY
    P.Name COLLATE Latin1_General_BIN ASC,
    H.EndDate DESC;
GO

-- Step 2: Compare with the default collation

SELECT
    P.Name,
    H.EndDate,
    H.ListPrice
FROM Production.Product AS P
INNER JOIN Production.ProductListPriceHistory AS H
    ON P.ProductID = H.ProductID
ORDER BY
    P.Name ASC,
    H.EndDate DESC;
GO

/*
====================================================
KEY CONCEPTS
====================================================

COLLATE:
Specifies the collation used for comparison
or sorting.

Latin1_General_BIN:
Applies binary sorting rules.

ORDER BY:
Controls the order of returned rows.

ASC:
Ascending order.

DESC:
Descending order.

IMPORTANT:

Binary sorting distinguishes characters
according to their binary representation.

The visible difference depends on the
product names present in the database.

PROFESSIONAL APPLICATION:

- Data standardization.
- Text comparison.
- Data quality analysis.
- Database collation management.

VALIDATION:
Pending execution in SSMS.
====================================================
*/
