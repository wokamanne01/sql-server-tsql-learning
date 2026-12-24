/*
CHAPTER 02 - EXERCISE 03: Writing Expressions
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You want to write an expression involving some variables. For example, you wish to concatenate the two address lines from Recipe 2-2.

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
Issue the statement SET to evaluate an expression and assign its result to a variable. The following example
uses SET to concatenate the two address lines into one, separating them by a semicolon:


DECLARE @AddressLine1 NVARCHAR(60);
DECLARE @AddressLine2 NVARCHAR(60);
DECLARE @OneLine NVARCHAR(120);

SELECT @AddressLine1 = AddressLine1, @AddressLine2 = AddressLine2
FROM Person.Address
WHERE AddressID = 66;
SET @OneLine = @AddressLine1 + '; ' + @AddressLine2;
SELECT @OneLine;


     Results are as follows:



--------------------------
4775 Kentucky Dr.; Unit E

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
