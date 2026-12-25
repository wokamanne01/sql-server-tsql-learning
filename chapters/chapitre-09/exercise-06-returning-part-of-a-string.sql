/*
============================================================
Chapter 09: Returning Part of a String
Exercise 06: Returning Part of a String
============================================================
Objective:
You are creating a call-center report that includes aggregations of data by area code and exchange of phone numbers in the system. You need to look at characters 1 to 3 and 5 to 7 of a phone number string.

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
SELECT  TOP (3)
        PhoneNumber,
        AreaCode = LEFT(PhoneNumber, 3),
        Exchange = SUBSTRING(PhoneNumber, 5, 3)
FROM    Person.PersonPhone
WHERE   PhoneNumber LIKE '[0-9][0-9][0-9]-[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Returning Part of a String
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
