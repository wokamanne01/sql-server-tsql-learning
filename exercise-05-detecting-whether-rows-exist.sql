/*
CHAPTER 02 - EXERCISE 05: Detecting Whether Rows Exist
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You want to write an IF...THEN...ELSE statement, but you want it based on whether a given query returns any rows. For example, you prefer silver-color bicycle parts but will accept a listing of black parts if no silver ones are available.

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
Use the IF EXISTS (...) syntax. Place a query inside the parentheses. The query in the following example
tests for the existence of parts that are silver in color:


IF EXISTS (
   SELECT * FROM Production.Product
   WHERE Color = 'Silver')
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

     Results from executing this IF...THEN...ELSE statement are as follows:



  ProductID Name                                               Color
----------- ---------------                                    -------
        952 Chain                                              Silver
        320 Chainring Bolts                                    Silver
        321 Chainring Nut                                      Silver



      If you’re following along by executing these examples yourself, try substituting “Orange” in place of
“Silver” and running the example again.

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
