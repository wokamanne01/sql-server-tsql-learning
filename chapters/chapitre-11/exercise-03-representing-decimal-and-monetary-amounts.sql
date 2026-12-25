/*
============================================================
Chapter 11: Representing Decimal and Monetary Amounts
Exercise 03: Representing Decimal and Monetary Amounts
============================================================
Objective:
You are working with decimal data, such as monetary amounts, for which precise, base-10 representation is critical. You want to create a variable or table column of an appropriate type. Chapter 11 ■ Working with Numbers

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
DECLARE @x0 decimal(7,0) = 1234567.
DECLARE @x1 decimal(7,1) = 123456.7
DECLARE @x2 decimal(7,2) = 12345.67
DECLARE @x3 decimal(7,3) = 1234.567
DECLARE @x4 decimal(7,4) = 123.4567
DECLARE @x5 decimal(7,5) = 12.34567
DECLARE @x6 decimal(7,6) = 1.234567
DECLARE @x7 decimal(7,7) = .1234567

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Representing Decimal and Monetary Amounts
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
