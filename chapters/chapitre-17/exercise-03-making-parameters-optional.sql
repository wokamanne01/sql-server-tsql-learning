/*
============================================================
Chapter 17: Making Parameters Optional
Exercise 03: Making Parameters Optional
============================================================
Objective:
You want to make certain parameters optional. For example, you are tired of having to always pass an 'x' to the LookupByAccount procedure. You want your names back in mixed case, but without ruining it for those who pass a 'U' to force uppe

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
DROP PROCEDURE dbo.LookupByAccount;

CREATE PROCEDURE dbo.LookupByAccount
(@AccountNumber VARCHAR(10),
 @UpperFlag CHAR(1) = 'x')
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

EXEC LookupByAccount 'AW00000019';

EXEC LookupByAccount 'AW00000019', 'U';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Making Parameters Optional
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
