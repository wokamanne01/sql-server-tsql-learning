/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 22: Paging Through a Result Set
====================================================

Objective:
Retrieve query results in pages using
OFFSET and FETCH.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Retrieve the first 10 products

SELECT
    ProductID,
    Name
FROM Production.Product
ORDER BY
    Name,
    ProductID
OFFSET 0 ROWS
FETCH NEXT 10 ROWS ONLY;
GO

-- Step 2: Retrieve 10 products starting
-- after the first 8 rows

SELECT
    ProductID,
    Name
FROM Production.Product
ORDER BY
    Name,
    ProductID
OFFSET 8 ROWS
FETCH NEXT 10 ROWS ONLY;
GO

-- Step 3: Retrieve the second page
-- without overlapping the first page

SELECT
    ProductID,
    Name
FROM Production.Product
ORDER BY
    Name,
    ProductID
OFFSET 10 ROWS
FETCH NEXT 10 ROWS ONLY;
GO

/*
====================================================
KEY CONCEPTS
====================================================

OFFSET:
Specifies how many rows to skip.

FETCH NEXT:
Specifies how many rows to return.

ORDER BY:
Defines the order used for pagination.

IMPORTANT:

OFFSET 0 FETCH NEXT 10:
Returns the first 10 rows.

OFFSET 8 FETCH NEXT 10:
Skips 8 rows, creating an overlap
with the first page.

OFFSET 10 FETCH NEXT 10:
Returns the next 10 rows.

ProductID is included in ORDER BY
to make sorting deterministic.

PROFESSIONAL APPLICATION:

- Application pagination.
- Large dataset exploration.
- Reporting interfaces.
- Data extraction.

VALIDATION:
Pending execution in SSMS.
====================================================
*/
