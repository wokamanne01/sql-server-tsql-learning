/*
============================================================
Chapter 13: Creating Auto-incrementing Columns
Exercise 17: Creating Auto-incrementing Columns
============================================================
Objective:
You need to create a column that automatically increments itself.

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
IF OBJECT_ID('dbo.Employees','U') IS NOT NULL
   DROP TABLE dbo.Employees;
CREATE TABLE dbo.Employees (
    employee_id INT IDENTITY PRIMARY KEY CLUSTERED,
    manager_id INT NULL REFERENCES dbo.Employees (employee_id),
    First_Name VARCHAR(50) NULL,
    Last_Name  VARCHAR(50) NULL,
    CONSTRAINT UQ_Employees_Name UNIQUE (First_Name, Last_Name));

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating Auto-incrementing Columns
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
