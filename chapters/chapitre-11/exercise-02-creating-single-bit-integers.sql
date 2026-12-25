/*
============================================================
Chapter 11: Creating Single-Bit Integers
Exercise 02: Creating Single-Bit Integers
============================================================
Objective:
Your application requires several on/off flags that you wish to store in the smallest possible space.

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
DECLARE @SunnyDayFlag bit

SET @SunnyDayFlag = 1;
SET @SunnyDayFlag = 'true'

SELECT @SunnyDayFlag;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating Single-Bit Integers
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
