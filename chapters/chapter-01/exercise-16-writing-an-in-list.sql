/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 16: Writing an IN-List
====================================================

Objective:
Filter records using multiple values
with the IN operator.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Retrieve products with selected colors

SELECT
    ProductID,
    Name,
    Color
FROM Production.Product
WHERE Color IN ('Silver', 'Black', 'Red');
GO

-- Step 2: Equivalent query using OR

SELECT
    ProductID,
    Name,
    Color
FROM Production.Product
WHERE Color = 'Silver'
   OR Color = 'Black'
   OR Color = 'Red';
GO

/*
====================================================
KEY CONCEPTS
====================================================

IN:
Tests whether a value belongs to a list.

OR:
Combines alternative conditions.

IMPORTANT:

IN is often more readable than multiple
OR conditions on the same column.

PROFESSIONAL APPLICATION:

- Product segmentation.
- Category filtering.
- Data extraction.
- Business reporting.

VALIDATION:
Pending execution in SSMS.
====================================================
*/
