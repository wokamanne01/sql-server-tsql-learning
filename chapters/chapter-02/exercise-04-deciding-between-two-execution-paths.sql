/*
====================================================
CHAPTER 02 - T-SQL RECIPES
Exercise 04: Deciding Between Two Execution Paths
==================================================== 

Objective:
You want control over which of two possible code paths is taken.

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
Write an IF statement as shown in the following example. Wrap each portion of the statement in a
BEGIN...END sequence. The example here demonstrates executing a query conditionally based on the
value of a local variable:


DECLARE @QuerySelector int = 3;
IF @QuerySelector = 1
BEGIN

   SELECT TOP 3 ProductID, Name, Color
   FROM Production.Product
   WHERE Color = 'Silver'
   ORDER BY Name;
END
   ELSE
BEGIN
   SELECT TOP 3 ProductID, Name, Color
   FROM Production.Product
   WHERE Color = 'Black'
   ORDER BY Name;
END;


    This IF...THEN...ELSE execution returns the following results:



  ProductID Name                      Color
----------- ------------------------- --------
        322 Chainring                 Black
        863 Full-Finger Gloves, L     Black
        862 Full-Finger Gloves, M     Black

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
