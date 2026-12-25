/*
============================================================
Chapter 02: Writing a Searched CASE Expression
Exercise 09: Writing a Searched CASE Expression
============================================================
Objective:
You want to evaluate a series of Boolean expressions. When an expression is true, you want to specify a corresponding return value. Chapter 2 ■ Elementary Programming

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
SELECT DepartmentID, Name,
       CASE
          WHEN Name = 'Research and Development' THEN 'Room A'
          WHEN (Name = 'Sales and Marketing' OR DepartmentID = 10) THEN 'Room B'
          WHEN Name LIKE 'T%'THEN 'Room C'
       ELSE 'Room D' END AS ConferenceRoom
FROM HumanResources.Department;

Execute this query, and your results should look as follows:

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Writing a Searched CASE Expression
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
