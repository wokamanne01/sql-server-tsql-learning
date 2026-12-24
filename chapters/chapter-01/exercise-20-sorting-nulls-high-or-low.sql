/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 20: Sorting Nulls High or Low
====================================================

Objective:
Control the position of NULL values
when sorting query results.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Sort products with NULL weights last

SELECT
    ProductID,
    Name,
    Weight
FROM Production.Product
ORDER BY
    CASE
        WHEN Weight IS NULL THEN 1
        ELSE 0
    END ASC,
    Weight DESC;
GO

-- Step 2: Sort products with NULL weights first

SELECT
    ProductID,
    Name,
    Weight
FROM Production.Product
ORDER BY
    CASE
        WHEN Weight IS NULL THEN 0
        ELSE 1
    END ASC,
    Weight ASC;
GO

/*
====================================================
KEY CONCEPTS
====================================================

NULL:
Represents a missing or unknown value.

CASE:
Evaluates conditions and returns
a corresponding value.

ORDER BY:
Controls the sorting of query results.

IMPORTANT:

In SQL Server, NULL values normally
appear first when sorting in ascending order.

A CASE expression allows explicit control
over their position.

PROFESSIONAL APPLICATION:

- Data quality reporting.
- Missing value management.
- Business Intelligence dashboards.
- Data preparation.

VALIDATION:
Pending execution in SSMS.
====================================================
*/
