/*
============================================================
Chapter 09: Returning Integer and Character Unicode Values
Exercise 02: Returning Integer and Character Unicode Values
============================================================
Objective:
Your application requires the Unicode values of a string’s characters, or passes you Unicode values that you must assemble into a string.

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
SELECT  UNICODE('G'),
        UNICODE('o'),
        UNICODE('o'),
        UNICODE('d'),
        UNICODE('!');

SELECT  NCHAR(71),
        NCHAR(111),
        NCHAR(111),
        NCHAR(100),
        NCHAR(33) ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Returning Integer and Character Unicode Values
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
