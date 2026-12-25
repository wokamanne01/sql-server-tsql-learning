/*
============================================================
Chapter 06: Returning Random Rows from a Table
Exercise 08: Returning Random Rows from a Table
============================================================
Objective:
You want to return a sampling of rows from a table.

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
SELECT  FirstName,
        LastName
FROM    Person.Person
TABLESAMPLE SYSTEM (2 PERCENT);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Returning Random Rows from a Table
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
