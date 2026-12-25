/*
============================================================
Chapter 02: Writing Expressions
Exercise 03: Writing Expressions
============================================================
Objective:
You want to write an expression involving some variables. For example, you wish to concatenate the two address lines from Recipe 2-2.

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
DECLARE @AddressLine1 NVARCHAR(60);
DECLARE @AddressLine2 NVARCHAR(60);
DECLARE @OneLine NVARCHAR(120);

SELECT @AddressLine1 = AddressLine1, @AddressLine2 = AddressLine2
FROM Person.Address
WHERE AddressID = 66;
SET @OneLine = @AddressLine1 + '; ' + @AddressLine2;
SELECT @OneLine;

--------------------------
4775 Kentucky Dr.; Unit E

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Writing Expressions
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
