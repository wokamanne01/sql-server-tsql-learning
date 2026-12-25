/*
============================================================
Chapter 17: Passing Parameters
Exercise 02: Passing Parameters
============================================================
Objective:
You want to pass values to a stored procedure to affect either its behavior or the results it returns. For example, you want to pass an account number and get the customer’s name in return. You also want to specify whether the name is retur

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
CREATE PROCEDURE dbo.LookupByAccount
(@AccountNumber VARCHAR(10),
 @UpperFlag CHAR(1))
AS
       SELECT   CASE UPPER(@UpperFlag)
                  WHEN 'U' THEN UPPER(FirstName)
                  ELSE FirstName
                END AS FirstName,
                CASE UPPER(@UpperFlag)
                  WHEN 'U' THEN UPPER(LastName)
                  ELSE LastName
                END AS LastName
       FROM     Person.Person
       WHERE    BusinessEntityID IN (SELECT CustomerID
                                     FROM   Sales.Customer
                                     WHERE  AccountNumber = @AccountNumber) ;

EXEC LookupByAccount 'AW00000019', 'u';

EXEC LookupByAccount 'AW00000019', 'U';
EXEC LookupByAccount 'AW00000019', 'x';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Passing Parameters
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
