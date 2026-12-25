/*
============================================================
Chapter 21: Nested Error Handling
Exercise 05: Nested Error Handling
============================================================
Objective:
There may be times when you will be required to use structured error handling, but you will need to ensure that errors are handled in either the try or catch block.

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
USE tempdb;
GO

BEGIN TRY
  SELECT 1/0 --This will raise a divide-by-zero error if not handled
        BEGIN TRY
                PRINT 'Inner Try'
        END TRY
        BEGIN CATCH
                PRINT CONVERT(CHAR(5), ERROR_NUMBER()) + 'Inner Catch'
        END CATCH
END TRY
BEGIN CATCH
  PRINT CONVERT(CHAR(5), ERROR_NUMBER()) + 'Outer Catch'
END CATCH;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Nested Error Handling
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
