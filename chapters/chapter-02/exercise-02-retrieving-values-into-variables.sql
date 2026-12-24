/*
====================================================
CHAPTER 02 - T-SQL RECIPES
Exercise 02: Retrieving Values into Variables
====================================================

Objective: 
You want to retrieve a value from the database to put into a variable for use in later T-SQL code.

Environment:
SQL Server 2022 Express Edition
Database: Verify prerequisites for this recipe

Author: Anne WOKAM
Status: Pending validation
Implementation: Reference-only - requires implementation and testing
====================================================
*/

-- Step 1: Review prerequisites and prepare an isolated test database.
-- Step 2: Adapt the example below before executing.
-- No modifying SQL has been enabled automatically.

/*
====================================================
REFERENCE EXCERPT - NOT EXECUTABLE AS-IS
====================================================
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

====================================================
EXPECTED RESULT
====================================================
Confirm the outcome described by the exercise.
Do not assume example output matches your environment.

====================================================
KEY CONCEPTS
====================================================
Review the T-SQL constructs used in the reference.

====================================================
VALIDATION
====================================================
Pending execution in SSMS.
Do not mark as completed before testing.
====================================================
*/
