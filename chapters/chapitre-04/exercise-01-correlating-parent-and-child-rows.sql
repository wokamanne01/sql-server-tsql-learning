/*
============================================================
Chapter 04: Correlating Parent and Child Rows
Exercise 01: Correlating Parent and Child Rows
============================================================
Objective:
You want to bring together data from parent and child tables. For example, you have a list of people in a parent table named Person, and a list of phone numbers in a child table named PersonPhone. Each person may have zero, one, or several 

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
SELECT  PersonPhone.BusinessEntityID,
        FirstName,
        LastName,
        PhoneNumber
FROM    Person.Person
        INNER JOIN Person.PersonPhone
            ON Person.BusinessEntityID = PersonPhone.BusinessEntityID
ORDER BY LastName,
        FirstName,
        Person.BusinessEntityID;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Correlating Parent and Child Rows
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
