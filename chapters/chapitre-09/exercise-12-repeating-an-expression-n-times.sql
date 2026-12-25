/*
============================================================
Chapter 09: Repeating an Expression N Times
Exercise 12: Repeating an Expression N Times
============================================================
Objective:
Often when testing an application’s user interface, you will need to populate sample data into a database, and that sample data must fill the database columns to the maximum length of character data allowed so as to ensure that the UI will 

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
SELECT REPLICATE ('W', 30) ;

SELECT REPLICATE ('W_', 30) ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Repeating an Expression N Times
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
