/*
============================================================
Chapter 17: Creating a Stored Procedure
Exercise 01: Creating a Stored Procedure
============================================================
Objective:
You want to create a simple stored procedure. For example, you want to return the results from a SELECT statement.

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
CREATE PROCEDURE dbo.ListCustomerNames
AS
       SELECT   CustomerID,
                LastName,
                FirstName
       FROM     Sales.Customer sc
                INNER JOIN Person.Person pp
                    ON sc.CustomerID = pp.BusinessEntityID
       ORDER BY LastName,
                FirstName;

EXEC dbo.ListCustomerNames;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a Stored Procedure
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
