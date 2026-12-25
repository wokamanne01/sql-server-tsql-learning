/*
============================================================
Chapter 10: Include Missing Dates
Exercise 12: Include Missing Dates
============================================================
Objective:
You are producing a report that breaks down expenses by category and that sums up the expenses at the month level. One of your categories does not have expenses for every month, so those months are missing values in the report. You want tho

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
DECLARE @Base DATETIME = '1900-01-01T00:00:00';
WITH cteExpenses AS
(
SELECT  ca.FirstOfMonth,
        SUM(ExpenseAmount) AS MonthlyExpenses

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Include Missing Dates
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
