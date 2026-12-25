/*
============================================================
Chapter 14: Querying a View’s Definition
Exercise 02: Querying a View’s Definition
============================================================
Objective:
You have a process that needs to know the definition of a view.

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
SELECT  definition
FROM    sys.sql_modules AS sm
WHERE   object_id = OBJECT_ID('dbo.v_Product_TransactionHistory');

SELECT  OBJECT_DEFINITION(OBJECT_ID('dbo.v_Product_TransactionHistory'));

EXECUTE sp_helptext 'dbo.v_Product_TransactionHistory';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Querying a View’s Definition
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
