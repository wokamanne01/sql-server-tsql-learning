/*
============================================================
Chapter 06: Retrieving Data Directly into Variables
Exercise 03: Retrieving Data Directly into Variables
============================================================
Objective:
You need to retrieve data with a query directly into a variable for subsequent use.

Environment:
Microsoft SQL Server 2022
SQL Server Management Studio (SSMS)

Database:
AdventureWorks2014 / TSQL_Practice (depending on exercise)

Author:
Anne WOKAM

Status:
Terminé et validé
============================================================
*/

-- Step 1: Review the source-derived SQL example below.
DECLARE @FirstHireDate DATE,
        @LastHireDate  DATE;

SELECT  @FirstHireDate = MIN(HireDate),
        @LastHireDate = MAX(HireDate)
FROM    HumanResources.Employee;

SELECT  @FirstHireDate AS FirstHireDate,
        @LastHireDate AS LastHireDate;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Retrieving Data Directly into Variables
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
