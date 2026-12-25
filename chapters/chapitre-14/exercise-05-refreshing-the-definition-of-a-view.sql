/*
============================================================
Chapter 14: Refreshing the Definition of a View
Exercise 05: Refreshing the Definition of a View
============================================================
Objective:
You have modified the structure of one of the tables used in a view, and now the view is returning incorrect results.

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
EXECUTE dbo.sp_refreshview N'dbo.v_Product_TransactionHistory';
EXECUTE sys.sp_refreshsqlmodule @name = N'dbo.v_Product_TransactionHistory';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Refreshing the Definition of a View
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
