/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 13: Testing for Existence
====================================================

Objective:
Determine whether records matching specific
conditions exist in a database.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Check whether employees have
-- more than 80 sick leave hours

SELECT TOP (1)
    1 AS EmployeeExists
FROM HumanResources.Employee
WHERE SickLeaveHours > 80;
GO

-- Step 2: Check existence using EXISTS
-- with a threshold of 40 hours

SELECT
    1 AS EmployeeExists
WHERE EXISTS
(
    SELECT 1
    FROM HumanResources.Employee
    WHERE SickLeaveHours > 40
);
GO

/*
====================================================
KEY CONCEPTS
====================================================

TOP (1):
Limits the result to one row.

EXISTS:
Tests whether a subquery returns at least one row.

WHERE:
Specifies the search condition.

EXPECTED RESULTS:

Step 1:
Returns 1 if at least one employee has more
than 80 sick leave hours; otherwise no row.

Step 2:
Returns 1 if at least one employee has more
than 40 sick leave hours; otherwise no row.

PROFESSIONAL APPLICATION:

- Data validation.
- Business rule verification.
- Data quality controls.
- Database integrity checks.

VALIDATION:
Pending execution in SSMS.
====================================================
*/
