/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 06: Returning Specific Rows
====================================================

Objective:
Retrieve specific rows from a table using
the WHERE clause and logical operators.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

-- Step 1: Select the database

USE AdventureWorks2014;
GO

-- Step 2: Retrieve people with the title 'Ms.'

SELECT
    Title,
    FirstName,
    LastName
FROM Person.Person
WHERE Title = 'Ms.';
GO

-- Step 3: Combine conditions using AND

SELECT
    Title,
    FirstName,
    LastName
FROM Person.Person
WHERE Title = 'Ms.'
  AND LastName = 'Antrim';
GO

-- Step 4: Combine conditions using OR

SELECT
    Title,
    FirstName,
    LastName
FROM Person.Person
WHERE Title = 'Ms.'
   OR LastName = 'Antrim';
GO

/*
====================================================
KEY CONCEPTS
====================================================

SELECT:
Specifies the columns to retrieve.

FROM:
Identifies the source table.

WHERE:
Filters rows according to specified conditions.

AND:
Returns rows only when all conditions are TRUE.

OR:
Returns rows when at least one condition is TRUE.

====================================================
EXPECTED RESULTS
====================================================

Step 2:
Returns people whose title is 'Ms.'.

Step 3:
Returns people whose title is 'Ms.'
and whose last name is 'Antrim'.

Step 4:
Returns people whose title is 'Ms.'
or whose last name is 'Antrim'.

====================================================
PROFESSIONAL APPLICATION
====================================================

Filtering data is essential for:

- Data extraction and transformation.
- Business Intelligence reporting.
- Data quality analysis.
- Database querying and analysis.

====================================================
VALIDATION
====================================================

Database: AdventureWorks2014
Table: Person.Person

Status: Pending execution in SSMS.

====================================================
*/
