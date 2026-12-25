/*
============================================================
Chapter 04: Eliminating Duplicate Values from a Union
Exercise 11: Eliminating Duplicate Values from a Union
============================================================
Objective:
You are writing a UNION query and prefer not to have duplicate rows in the results. For example, you wish to generate a list of unique surnames from among employees and salespersons.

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
SELECT  P1.LastName
FROM    HumanResources.Employee E
        INNER JOIN Person.Person P1
            ON E.BusinessEntityID = P1.BusinessEntityID
UNION
SELECT  P2.LastName
FROM    Sales.SalesPerson SP
        INNER JOIN Person.Person P2
            ON SP.BusinessEntityID = P2.BusinessEntityID;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Eliminating Duplicate Values from a Union
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
