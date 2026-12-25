/*
============================================================
Chapter 17: Making Early Parameters Optional
Exercise 04: Making Early Parameters Optional
============================================================
Objective:
The parameter you want to make optional precedes one that is mandatory. You are thus unable to skip that parameter, even though you’ve specified a default value for it.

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
CREATE PROCEDURE dbo.LookupByAccount2
(@UpperFlag CHAR(1) = 'x',
@AccountNumber VARCHAR(10))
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

EXEC LookupByAccount2 @AccountNumber = 'AW00000019';

EXEC LookupByAccount2 @AccountNumber = 'AW00000019', @UpperFlag = DEFAULT;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Making Early Parameters Optional
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
