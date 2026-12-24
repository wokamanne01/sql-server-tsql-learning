/*
CHAPTER 02 - EXERCISE 02: Retrieving Values into Variables
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You want to retrieve a value from the database to put into a variable for use in later T-SQL code.

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
Declare variables to hold whatever values you need. Issue a query that returns zero or one rows. Specify
the primary key, or a unique key, of the target row in your WHERE clause. Assign the column values to the
variables, as shown in the following example:


DECLARE @AddressLine1 NVARCHAR(60);
DECLARE @AddressLine2 NVARCHAR(60);
SELECT @AddressLine1 = AddressLine1, @AddressLine2 = AddressLine2
FROM Person.Address
WHERE AddressID = 66;
SELECT @AddressLine1 AS Address1, @AddressLine2 AS Address2;


    The results are as follows:



Address1           Address2
-----------------  --------
4775 Kentucky Dr.  Unit E

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
