/*
============================================================
Chapter 02: Pausing Execution for a Period of Time
Exercise 12: Pausing Execution for a Period of Time
============================================================
Objective:
You want to pause execution for an amount of time or until a given time of day.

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
Execute the WAITFOR statement For example, you can delay for a specific number of hours, minutes, and
seconds:

WAITFOR DELAY '00:00:10';
BEGIN
   SELECT TransactionID, Quantity
   FROM Production.TransactionHistory;
END;

WAITFOR TIME '12:22:00';
BEGIN
   SELECT COUNT(*)
   FROM Production.TransactionHistory;
END;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Pausing Execution for a Period of Time
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
