/*
============================================================
Chapter 09: Removing Leading and Trailing Blanks
Exercise 11: Removing Leading and Trailing Blanks
============================================================
Objective:
You have text entered through an application that may contain leading or trailing blanks, and you would like to remove these blanks before storing the data.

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
SELECT CONCAT('''', LTRIM('     String with leading and trailing blanks.     '), '''' );

SELECT CONCAT('''', RTRIM('     String with leading and trailing blanks.     '), '''' );

SELECT CONCAT('''', LTRIM(RTRIM('   String with leading and trailing blanks.    ')), '''' );

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Removing Leading and Trailing Blanks
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
