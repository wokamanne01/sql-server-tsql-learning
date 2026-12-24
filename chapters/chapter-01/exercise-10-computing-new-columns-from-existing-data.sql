/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 10: Computing New Columns from Existing Data 
====================================================

Objective:
Create calculated columns using SQL expressions.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: Calculate total available time off

SELECT
    BusinessEntityID AS [EmployeeID],
    VacationHours + SickLeaveHours AS [AvailableTimeOff]
FROM HumanResources.Employee;
GO

/*
KEY CONCEPTS:

Calculated column:
A column generated from an expression.

+:
Arithmetic addition operator.

AvailableTimeOff:
Sum of vacation hours and sick leave hours.

The calculation does not modify
the original table.

VALIDATION:
Pending execution in SSMS.
*/
