/*
============================================================
Chapter 23: Specifying Join Order
Exercise 06: Specifying Join Order
============================================================
Objective:
You are joining two or more tables. You want to force the order in which the tables are accessed while executing the join. Chapter 23 ■ Hints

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
SELECT  PP.FirstName, PP.LastName, PA.City
FROM    Person.Person PP
        INNER JOIN Person.BusinessEntityAddress PBA
            ON PP.BusinessEntityID = PBA.BusinessEntityID
        INNER JOIN Person.Address PA
            ON PBA.AddressID = PA.AddressID
OPTION (FORCE ORDER)

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Specifying Join Order
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
