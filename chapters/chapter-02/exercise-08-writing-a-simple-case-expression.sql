/*
============================================================
Chapter 02: Writing a Simple CASE Expression
Exercise 08: Writing a Simple CASE Expression
============================================================
Objective:
You have a scalar expression, table column, or variable that can take on a well-defined set of possible values. You want to specify an output value for each possible input value. For example, you want to translate department names into conf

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
SELECT DepartmentID AS DeptID, Name, GroupName,
       CASE GroupName
          WHEN 'Research and Development' THEN 'Room A'
          WHEN 'Sales and Marketing' THEN 'Room B'
          WHEN 'Manufacturing' THEN 'Room C'
       ELSE 'Room D'
       END AS ConfRoom
FROM HumanResources.Department;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Writing a Simple CASE Expression
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
