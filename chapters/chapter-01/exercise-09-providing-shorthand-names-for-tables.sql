/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 09: Providing Shorthand Names for Tables
====================================================

Objective:
Use table aliases to simplify SQL queries.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Use a table alias

SELECT
    E.BusinessEntityID AS [Employee ID],
    E.VacationHours AS [Vacation],
    E.SickLeaveHours AS [Sick Time]
FROM HumanResources.Employee AS E
WHERE E.VacationHours > 40;
GO

/*
KEY CONCEPTS:

AS E:
Assigns the alias E to the Employee table.

E.BusinessEntityID:
References a column through its table alias.

WHERE:
Filters employees with more than
40 vacation hours.

VALIDATION:
Pending execution in SSMS.
*/
