/*
============================================================
Chapter 17: Encrypting a Stored Procedure
Exercise 12: Encrypting a Stored Procedure
============================================================
Objective:
You want to encrypt a stored procedure to prevent others from querying the system catalog views to view your code.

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
CREATE PROCEDURE dbo.SEL_EmployeePayHistory
       WITH ENCRYPTION
AS
       SELECT   BusinessEntityID,
                RateChangeDate,
                Rate,
                PayFrequency,
                ModifiedDate
       FROM     HumanResources.EmployeePayHistory;

EXEC sp_helptext SEL_EmployeePayHistory;

SELECT  definition
FROM    sys.sql_modules m
        INNER JOIN sys.objects o
            ON m.object_id = o.object_id
WHERE   o.type = 'P'
        AND o.name = 'SEL_EmployeePayHistory';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Encrypting a Stored Procedure
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
