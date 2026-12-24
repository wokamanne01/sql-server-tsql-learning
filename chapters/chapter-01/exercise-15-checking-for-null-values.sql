/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 15: Checking for Null Values
====================================================

Objective:
Identify records containing missing
or unknown values.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Find products with unknown weight

SELECT
    ProductID,
    Name,
    Weight
FROM Production.Product
WHERE Weight IS NULL;
GO

-- Step 2: Find products with a known weight

SELECT
    ProductID,
    Name,
    Weight
FROM Production.Product
WHERE Weight IS NOT NULL;
GO

/*
====================================================
KEY CONCEPTS
====================================================

NULL:
Represents a missing or unknown value.

IS NULL:
Identifies rows containing NULL values.

IS NOT NULL:
Identifies rows containing non-NULL values.

IMPORTANT:

NULL is not equivalent to zero
or an empty string.

Do not use = NULL or <> NULL
to test for missing values.

PROFESSIONAL APPLICATION:

- Data quality analysis.
- Missing data identification.
- Data cleaning.
- ETL validation.

VALIDATION:
Pending execution in SSMS.
====================================================
*/
