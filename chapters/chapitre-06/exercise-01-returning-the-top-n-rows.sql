/*
============================================================
Chapter 06: Returning the Top N Rows
Exercise 01: Returning the Top N Rows
============================================================
Objective:
You want to return only the last five dates on which any employee was hired.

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
SELECT  TOP (5) HireDate
FROM    HumanResources.Employee
GROUP BY HireDate
ORDER BY HireDate DESC;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Returning the Top N Rows
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
