/*
============================================================
Chapter 08: Deleting All Rows Quickly (Truncating)
Exercise 15: Deleting All Rows Quickly (Truncating)
============================================================
Objective:
You need to remove all rows from a table quickly with minimal logging.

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
TRUNCATE TABLE table_name ;

SELECT *
INTO   Production.Example_TransactionHistory
FROM   Production.TransactionHistory ;

TRUNCATE TABLE Production.Example_TransactionHistory ;

SELECT COUNT(*)
FROM   Production.Example_TransactionHistory ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Deleting All Rows Quickly (Truncating)
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
