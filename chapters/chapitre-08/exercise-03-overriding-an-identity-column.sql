/*
============================================================
Chapter 08: Overriding an IDENTITY Column
Exercise 03: Overriding an IDENTITY Column
============================================================
Objective:
You have a table with an IDENTITY column defined. You need to override the IDENTITY property and insert explicit values into the IDENTITY column.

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
SET IDENTITY_INSERT [database_name.[schema_name].]table { ON | OFF }

INSERT INTO HumanResources.Department (DepartmentID, Name, GroupName)
VALUES (17, 'Database Services', 'Information Technology');

SET IDENTITY_INSERT HumanResources.Department ON;

INSERT HumanResources.Department (DepartmentID, Name, GroupName)
VALUES (17, 'Database Services', 'Information Technology');

SET IDENTITY_INSERT HumanResources.Department OFF;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Overriding an IDENTITY Column
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
