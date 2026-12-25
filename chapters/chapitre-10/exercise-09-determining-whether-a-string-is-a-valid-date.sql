/*
============================================================
Chapter 10: Determining Whether a String Is a Valid Date
Exercise 09: Determining Whether a String Is a Valid Date
============================================================
Objective:
You need to determine whether the value of a string is a valid date.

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
SELECT  MyData,
        ISDATE(MyData) AS IsADate
FROM    ( VALUES ( 'IsThisADate'),
                 ( '2012-02-14'),
                 ( '2012-01-01T00:00:00'),
                 ( '2012-12-31T23:59:59.9999999') ) dt (MyData);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Determining Whether a String Is a Valid Date
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
