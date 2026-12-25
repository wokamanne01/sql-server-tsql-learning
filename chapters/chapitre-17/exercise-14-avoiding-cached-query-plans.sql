/*
============================================================
Chapter 17: Avoiding Cached Query Plans
Exercise 14: Avoiding Cached Query Plans
============================================================
Objective:
Your procedure produces wildly different query results based on the application calling it because of the varying selectivity of qualified columns, so much so that the retained execution plan causes performance issues when varying input par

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
ALTER PROCEDURE dbo.LookupByAccount2
      (
       @UpperFlag VARCHAR(1) = 'x',
       @AccountNumber VARCHAR(10)
      )
      WITH RECOMPILE
AS
      SELECT    CASE UPPER(@UpperFlag)
                  WHEN 'U' THEN UPPER(FirstName)
                  ELSE FirstName
                END AS FirstName,
                CASE UPPER(@UpperFlag)
                  WHEN 'U' THEN UPPER(LastName)
                  ELSE LastName
                END AS LastName

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Avoiding Cached Query Plans
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
