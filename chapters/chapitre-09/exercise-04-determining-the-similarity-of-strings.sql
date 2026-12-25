/*
============================================================
Chapter 09: Determining the Similarity of Strings
Exercise 04: Determining the Similarity of Strings
============================================================
Objective:
You are designing a call-center application to help the agents look up customers by last name while speaking with the customer on the phone. The agents would like to guess at the spelling of the name to narrow the search results and then wo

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
SELECT  DISTINCT
        SOUNDEX(LastName),
        SOUNDEX('Smith'),
        LastName
FROM    Person.Person
WHERE   SOUNDEX(LastName) = SOUNDEX('Smith');

SELECT  DISTINCT
        SOUNDEX(LastName),
        SOUNDEX('Smith'),
        DIFFERENCE(LastName, 'Smith'),
        LastName
FROM    Person.Person
WHERE   DIFFERENCE(LastName, 'Smith') = 4;

SELECT DIFFERENCE('Smith','Schmidt');

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Determining the Similarity of Strings
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
