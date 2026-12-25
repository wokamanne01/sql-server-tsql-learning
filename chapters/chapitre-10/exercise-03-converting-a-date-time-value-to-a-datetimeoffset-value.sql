/*
============================================================
Chapter 10: Converting a Date/Time Value to a Datetimeoffset Value
Exercise 03: Converting a Date/Time Value to a Datetimeoffset Value
============================================================
Objective:
You need to convert a date/time value to a datetimeoffset value for use in the SWITCHOFFSET function. ■■Note A datetimeoffset is a data type that was introduced in SQL Server 2008. It is based upon a 24-hour clock and is aware of the time z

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
SELECT  TODATETIMEOFFSET(GETDATE(), '-05:00') AS [Eastern Time Zone Time],
        SYSDATETIMEOFFSET() [Current System Time];

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Converting a Date/Time Value to a Datetimeoffset Value
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
