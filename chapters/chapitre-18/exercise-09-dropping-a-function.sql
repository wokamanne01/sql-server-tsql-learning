/*
============================================================
Chapter 18: Dropping a Function
Exercise 09: Dropping a Function
============================================================
Objective:
You no longer need a user-defined function in your database. You have confirmed that it is not used anywhere else, and you need to remove it from the database.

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
DROP FUNCTION { [ schema_name. ] function_name } [ ,...n ]

Use AdventureWorks2014;
GO
DROP FUNCTION dbo.udf_ParseArray;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Dropping a Function
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
