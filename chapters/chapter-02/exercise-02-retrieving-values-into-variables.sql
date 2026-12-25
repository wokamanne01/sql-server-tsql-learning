/*
============================================================
Chapter 02: Retrieving Values into Variables
Exercise 02: Retrieving Values into Variables
============================================================
Objective:
You want to retrieve a value from the database to put into a variable for use in later T-SQL code.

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
Declare variables to hold whatever values you need. Issue a query that returns zero or one rows. Specify
the primary key, or a unique key, of the target row in your WHERE clause. Assign the column values to the
variables, as shown in the following example:

DECLARE @AddressLine1 NVARCHAR(60);
DECLARE @AddressLine2 NVARCHAR(60);
SELECT @AddressLine1 = AddressLine1, @AddressLine2 = AddressLine2
FROM Person.Address
WHERE AddressID = 66;
SELECT @AddressLine1 AS Address1, @AddressLine2 AS Address2;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Retrieving Values into Variables
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
