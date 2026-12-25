/*
============================================================
Chapter 09: Reversing the Order of Characters in a String
Exercise 14: Reversing the Order of Characters in a String
============================================================
Objective:
You wish to return a string with the characters in the reverse order from the string.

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
SELECT REVERSE('Hello World');

SELECT  Path = LEFT(physical_name, LEN(physical_name) -
               CHARINDEX('\', REVERSE(physical_name)) + 1),
        FileName = RIGHT(physical_name, CHARINDEX('\', REVERSE(physical_name)) - 1)
FROM    sys.database_files;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Reversing the Order of Characters in a String
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
