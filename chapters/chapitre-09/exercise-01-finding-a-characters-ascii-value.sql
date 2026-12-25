/*
============================================================
Chapter 09: Finding a Character’s ASCII Value
Exercise 01: Finding a Character’s ASCII Value
============================================================
Objective:
Your application requires the ASCII values of a string’s characters, or passes you ASCII values that you must then assemble into a string.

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
SELECT  ASCII('H'),
        ASCII('e'),
        ASCII('l'),
        ASCII('l'),
        ASCII('o');

SELECT  CHAR(72),
        CHAR(101),
        CHAR(108),
        CHAR(108),
        CHAR(111) ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Finding a Character’s ASCII Value
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
