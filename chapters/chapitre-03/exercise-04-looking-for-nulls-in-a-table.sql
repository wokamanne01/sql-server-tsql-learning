/*
============================================================
Chapter 03: Looking for NULLs in a Table
Exercise 04: Looking for NULLs in a Table
============================================================
Objective:
You have a table with a nullable column. You would like to return rows either where that column is NULL or where that column is not NULL.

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
DECLARE @value INT = NULL;

SELECT  CASE WHEN @value = NULL THEN 1
             WHEN @value <> NULL THEN 2
             WHEN @value IS NULL THEN 3
             ELSE 4
        END ;

SELECT TOP 5
        LastName, FirstName, MiddleName
FROM    Person.Person
WHERE   MiddleName IS NULL ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Looking for NULLs in a Table
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
