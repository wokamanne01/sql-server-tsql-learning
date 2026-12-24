/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 23: Sampling a Subset of Rows
====================================================

Objective:
Retrieve an approximate sample of rows
using the TABLESAMPLE clause.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Retrieve approximately 5%
-- of the purchase order table

SELECT *
FROM Purchasing.PurchaseOrderHeader
TABLESAMPLE (5 PERCENT);
GO

-- Step 2: Retrieve an approximate
-- sample of 200 rows

SELECT *
FROM Purchasing.PurchaseOrderHeader
TABLESAMPLE (200 ROWS);
GO

-- Step 3: Retrieve a reproducible sample
-- for the same underlying table layout

SELECT *
FROM Purchasing.PurchaseOrderHeader
TABLESAMPLE (5 PERCENT)
REPEATABLE (100);
GO

/*
====================================================
KEY CONCEPTS
====================================================

TABLESAMPLE:
Retrieves an approximate sample of rows.

PERCENT:
Specifies an approximate percentage.

ROWS:
Specifies an approximate number of rows.

REPEATABLE:
Uses a seed to help reproduce the sample.

IMPORTANT:

TABLESAMPLE operates on data pages.

It does not guarantee an exact number
of returned rows.

REPEATABLE does not guarantee identical
results if the underlying data or
physical table layout changes.

PROFESSIONAL APPLICATION:

- Data exploration.
- Preliminary data analysis.
- Large table inspection.
- Development and testing.

VALIDATION:
Pending execution in SSMS.
====================================================
*/
