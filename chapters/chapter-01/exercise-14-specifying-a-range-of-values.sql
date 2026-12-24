/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 14: Specifying a Range of Values
====================================================

Objective:
Filter records within a specified range
using the BETWEEN operator.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Retrieve sales orders shipped
-- between July 23 and July 24, 2005

SELECT
    SalesOrderID,
    ShipDate
FROM Sales.SalesOrderHeader
WHERE ShipDate BETWEEN
    '2005-07-23T00:00:00'
    AND '2005-07-24T23:59:59';
GO

-- Step 2: Alternative recommended for
-- date and datetime filtering

SELECT
    SalesOrderID,
    ShipDate
FROM Sales.SalesOrderHeader
WHERE ShipDate >= '2005-07-23'
  AND ShipDate < '2005-07-25';
GO

/*
====================================================
KEY CONCEPTS
====================================================

BETWEEN:
Filters values within an inclusive range.

>=:
Greater than or equal to.

<:
Less than.

IMPORTANT:

BETWEEN includes both boundary values.

For datetime columns, a half-open interval
(>= start AND < next day) is generally safer
because it includes fractional seconds.

PROFESSIONAL APPLICATION:

- Sales reporting.
- Date-based filtering.
- Financial analysis.
- Business Intelligence reporting.

VALIDATION:
Pending execution in SSMS.
====================================================
*/
