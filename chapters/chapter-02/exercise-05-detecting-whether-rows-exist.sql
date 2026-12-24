/*
====================================================
CHAPTER 02 - T-SQL RECIPES
Exercise 05: Detecting Whether Rows Exist
====================================================

Objective:
You want to write an IF...THEN...ELSE statement, but you want it based on whether a given query returns any rows. For example, you prefer silver-color bicycle parts but will accept a listing of black parts if no silver ones are available.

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
