/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 11: Negating a Search Condition
====================================================

Objective:
Exclude rows using the NOT operator.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Retrieve people whose title is not Ms.

SELECT
    Title,
    FirstName,
    LastName
FROM Person.Person
WHERE NOT Title = 'Ms.';
GO

-- Step 2: Alternative using <>

SELECT
    Title,
    FirstName,
    LastName
FROM Person.Person
WHERE Title <> 'Ms.';
GO

/*
KEY CONCEPTS:

NOT:
Negates a logical condition.

<>:
Not-equal comparison operator.

IMPORTANT:

Rows where Title is NULL are not returned
by these conditions.

VALIDATION:
Pending execution in SSMS.
*/
