/*
============================================================
Chapter 13: Inserting Values into an Identity Column
Exercise 20: Inserting Values into an Identity Column
============================================================
Objective:
You have accidentally deleted some data from a table with an identity column, and you need to insert the missing data from a backup into the table. You need to keep the original identity column values.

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
SET IDENTITY_INSERT dbo.Employees ON;
INSERT INTO dbo.Employees (employee_id, manager_id, First_Name, Last_Name)
VALUES (5, 1, 'Joe', 'Smith');
SET IDENTITY_INSERT dbo.Employees OFF;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Inserting Values into an Identity Column
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
