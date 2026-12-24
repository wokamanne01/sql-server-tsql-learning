/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 17: Performing Wildcard Searches
====================================================

Objective:
Search for text patterns using LIKE
and wildcard characters.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Find products starting with B

SELECT
    ProductID,
    Name
FROM Production.Product
WHERE Name LIKE 'B%';
GO

-- Step 2: Find products containing the word Bike

SELECT
    ProductID,
    Name
FROM Production.Product
WHERE Name LIKE '%Bike%';
GO

-- Step 3: Find products ending with Ball

SELECT
    ProductID,
    Name
FROM Production.Product
WHERE Name LIKE '%Ball';
GO

/*
====================================================
KEY CONCEPTS
====================================================

LIKE:
Searches for character patterns.

%:
Represents zero or more characters.

_:
Represents exactly one character.

EXAMPLES:

'B%'    : Starts with B.
'%Bike%': Contains Bike.
'%Ball' : Ends with Ball.

IMPORTANT:

Case sensitivity depends on the
database or column collation.

PROFESSIONAL APPLICATION:

- Text filtering.
- Product searches.
- Data exploration.
- Data quality checks.

VALIDATION:
Pending execution in SSMS.
====================================================
*/
