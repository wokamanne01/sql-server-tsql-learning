/*
============================================================
Chapter 14: Obtaining a List of All Columns in a View
Exercise 04: Obtaining a List of All Columns in a View
============================================================
Objective:
You need to know the names of all the columns in a view.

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
SELECT  name,
        column_id
FROM    sys.columns
WHERE   object_id = OBJECT_ID('dbo.v_Product_TransactionHistory');

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Obtaining a List of All Columns in a View
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
