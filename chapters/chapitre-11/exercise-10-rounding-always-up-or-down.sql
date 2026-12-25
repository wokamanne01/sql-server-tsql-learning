/*
============================================================
Chapter 11: Rounding Always Up or Down
Exercise 10: Rounding Always Up or Down
============================================================
Objective:
You want to force a result to an integer value. You want to always round either up or down.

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
SELECT CEILING(-1.23), FLOOR (-1.23), CEILING(1.23), FLOOR(1.23);

------- ------- ------- -------
     -1      -2       2       1

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Rounding Always Up or Down
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
