/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 05: Querying a Table
====================================================

Objective:
Retrieve specific employee information using SELECT.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Completed
====================================================
*/

-- Step 1: Select the database
USE AdventureWorks2014;
GO

-- Step 2: Verify the current database
SELECT DB_NAME() AS CurrentDatabase;
GO

-- Step 3: Retrieve employee information
SELECT
    NationalIDNumber,
    LoginID,
    JobTitle
FROM HumanResources.Employee;
GO

/*
====================================================
KEY CONCEPTS
====================================================

SELECT:
Specifies the columns to retrieve.

FROM:
Identifies the source table.

HumanResources:
Schema containing the Employee table.

Employee:
Table containing employee information.

====================================================
EXPECTED RESULTS
====================================================

The query returns three columns:

- NationalIDNumber
- LoginID
- JobTitle

Each row represents an employee.

====================================================
VALIDATION
====================================================

Database: AdventureWorks2014
Table: HumanResources.Employee
Status: Successfully executed in SSMS.

====================================================
*/
