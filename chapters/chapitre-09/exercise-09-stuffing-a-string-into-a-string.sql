/*
============================================================
Chapter 09: Stuffing a String into a String
Exercise 09: Stuffing a String into a String
============================================================
Objective:
You need to insert a string into another string.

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
SELECT STUFF ( 'My cat''s name is X. Have you met him?', 18, 1, 'Edgar' );

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Stuffing a String into a String
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
