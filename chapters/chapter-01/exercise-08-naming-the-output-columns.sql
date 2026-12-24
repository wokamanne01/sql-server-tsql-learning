/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 08: Naming the Output Columns
====================================================

Objective:
Rename output columns using SQL aliases.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Retrieve employee information with aliases

SELECT
    BusinessEntityID AS [Employee ID],
    VacationHours AS [Vacation],
    SickLeaveHours AS [Sick Time]
FROM HumanResources.Employee;
GO

/*
KEY CONCEPTS:

AS:
Assigns an alias to an output column.

Column aliases:
Improve readability without modifying
the original database structure.

EXPECTED RESULTS:

Employee ID | Vacation | Sick Time

VALIDATION:
Pending execution in SSMS.
*/
