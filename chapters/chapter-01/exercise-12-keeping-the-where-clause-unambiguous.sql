/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 12: Keeping the WHERE Clause Unambiguous
==================================================== 

Objective:
Use parentheses to control logical conditions
in SQL queries.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Combine AND and OR using parentheses

SELECT
    Title,
    FirstName,
    LastName
FROM Person.Person
WHERE Title = 'Ms.'
  AND (
        FirstName = 'Catherine'
        OR LastName = 'Adams'
      );
GO

/*
KEY CONCEPTS:

AND:
Requires all combined conditions to be TRUE.

OR:
Requires at least one condition to be TRUE.

Parentheses ():
Control the logical grouping of conditions.

EXPECTED RESULTS:

Returns people whose title is Ms.
and whose first name is Catherine
or last name is Adams.

VALIDATION:
Pending execution in SSMS.
*/
