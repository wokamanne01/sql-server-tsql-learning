/*
============================================================
Chapter 25: Using XML to Return a Delimited String
Exercise 10: Using XML to Return a Delimited String
============================================================
Objective:
You want to return a comma-delimited string from the values of a table’s column.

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
SELECT STUFF((SELECT TOP (25) ',' + CONVERT(VARCHAR(15), BusinessEntityID)
              FROM AdventureWorks2014.HumanResources.Employee
              ORDER BY BusinessEntityID
              FOR XML PATH(''), TYPE).value('.','varchar(max)'),1,1,'');

-----------------------------------------------------------------
1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Using XML to Return a Delimited String
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
