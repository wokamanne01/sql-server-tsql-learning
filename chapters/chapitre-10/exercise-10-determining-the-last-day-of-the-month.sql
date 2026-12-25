/*
============================================================
Chapter 10: Determining the Last Day of the Month
Exercise 10: Determining the Last Day of the Month
============================================================
Objective:
You need to determine what the last day of the month is for a date you are working with.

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
        EOMONTH(MyData) AS LastDayOfThisMonth,
        EOMONTH(MyData, 1) AS LastDayOfNextMonth
FROM    (VALUES ('2012-02-14T00:00:00' ),
                ('2012-01-01T00:00:00'),
                ('2012-12-31T23:59:59.9999999')) dt(MyData);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Determining the Last Day of the Month
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
