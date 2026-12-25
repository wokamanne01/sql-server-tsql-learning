/*
============================================================
Chapter 09: Locating Characters in a String
Exercise 03: Locating Characters in a String
============================================================
Objective:
You need to find out where a string segment or character pattern starts within the context of a larger string. For example, you need to find all of the street addresses that match a pattern you are looking for.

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
SELECT CHARINDEX('string to find','This is the bigger string to find something in.');

SELECT TOP 10
        AddressID,
        AddressLine1,
        PATINDEX('%[0]%Olive%', AddressLine1)
FROM    Person.Address
WHERE   PATINDEX('%[0]%Olive%', AddressLine1) > 0;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Locating Characters in a String
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
