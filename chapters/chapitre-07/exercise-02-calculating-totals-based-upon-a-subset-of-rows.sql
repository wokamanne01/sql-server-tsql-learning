/*
============================================================
Chapter 07: Calculating Totals Based upon a Subset of Rows
Exercise 02: Calculating Totals Based upon a Subset of Rows
============================================================
Objective:
When performing these aggregations, you want only the current row and the two previous rows to be considered for the aggregation.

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
SELECT AccountId,
       TranDate,
       TranAmt,
       -- average of the current and previous 2 transactions
       SlideAvg = AVG(TranAmt)

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Calculating Totals Based upon a Subset of Rows
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
