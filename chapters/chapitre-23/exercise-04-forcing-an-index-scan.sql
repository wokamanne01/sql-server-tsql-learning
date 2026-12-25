/*
============================================================
Chapter 23: Forcing an Index Scan
Exercise 04: Forcing an Index Scan
============================================================
Objective:
The optimizer underestimates the number of rows to be returned from a table and chooses to execute a seek operation against an index on the table. You know from your knowledge of the data that an index scan is the better choice.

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
SELECT DISTINCT
        TransactionID,
        TransactionDate
FROM    Production.TransactionHistory WITH (FORCESCAN)
WHERE   ReferenceOrderID BETWEEN 1000 AND 100000;

If you like, you can specify which index to scan:

SELECT DISTINCT
        TransactionID,
        TransactionDate
FROM    Production.TransactionHistory WITH (FORCESCAN,
        INDEX (PK_TransactionHistory_TransactionID))
WHERE   ReferenceOrderID BETWEEN 1000 AND 100000;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Forcing an Index Scan
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
