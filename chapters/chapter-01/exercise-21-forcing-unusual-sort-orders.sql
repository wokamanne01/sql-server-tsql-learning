/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 21: Forcing Unusual Sort Orders
====================================================

Objective:
Apply custom sorting rules using
the CASE expression.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Display red products first

SELECT
    P.ProductID,
    P.Name,
    P.Color
FROM Production.Product AS P
WHERE P.Color IS NOT NULL
ORDER BY
    CASE
        WHEN P.Color = 'Red' THEN 0
        ELSE 1
    END,
    P.Color,
    P.Name;
GO

-- Step 2: Apply a custom color priority

SELECT
    P.ProductID,
    P.Name,
    P.Color
FROM Production.Product AS P
WHERE P.Color IS NOT NULL
ORDER BY
    CASE P.Color
        WHEN 'Red' THEN 1
        WHEN 'Black' THEN 2
        WHEN 'Silver' THEN 3
        ELSE 4
    END,
    P.Name;
GO

/*
====================================================
KEY CONCEPTS
====================================================

CASE:
Evaluates conditions and assigns values.

ORDER BY:
Sorts query results.

Custom sorting:
Allows business-specific ordering
instead of alphabetical sorting.

PROFESSIONAL APPLICATION:

- Product prioritization.
- Business reporting.
- Dashboard preparation.
- Custom classification.

VALIDATION:
Pending execution in SSMS.
====================================================
*/
