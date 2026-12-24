/*
CHAPTER 02 - EXERCISE 04: Deciding Between Two Execution Paths
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You want control over which of two possible code paths is taken.

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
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

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
