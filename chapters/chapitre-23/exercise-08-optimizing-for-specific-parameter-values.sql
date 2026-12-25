/*
============================================================
Chapter 23: Optimizing for Specific Parameter Values
Exercise 08: Optimizing for Specific Parameter Values
============================================================
Objective:
You want to avoid trouble from parameter-sniffing by instructing the optimizer to consider specific values when parsing a query that has bind variables. Chapter 23 ■ Hints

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
DECLARE @TTYPE NCHAR(1);
SET @TTYPE = 'P';

SELECT  *
FROM    Production.TransactionHistory TH
WHERE   TH.TransactionType = @TTYPE
OPTION (OPTIMIZE FOR (@TTYPE = 'S'));

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Optimizing for Specific Parameter Values
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
