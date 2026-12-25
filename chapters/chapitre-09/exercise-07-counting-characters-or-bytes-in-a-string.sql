/*
============================================================
Chapter 09: Counting Characters or Bytes in a String
Exercise 07: Counting Characters or Bytes in a String
============================================================
Objective:
Your application requires you to return the length or size (in bytes) of strings that you return from a stored procedure.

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
SELECT LEN(N'She sells sea shells by the sea shore.  ');

SELECT DATALENGTH(N'She sells sea shells by the sea shore.  ');

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Counting Characters or Bytes in a String
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
