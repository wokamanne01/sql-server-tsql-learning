/*
============================================================
Chapter 02: Detecting Whether Rows Exist
Exercise 05: Detecting Whether Rows Exist
============================================================
Objective:
You want to write an IF...THEN...ELSE statement, but you want it based on whether a given query returns any rows. For example, you prefer silver-color bicycle parts but will accept a listing of black parts if no silver ones are available.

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

If you’re following along by executing these examples yourself, try substituting “Orange” in place of
“Silver” and running the example again.

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Detecting Whether Rows Exist
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
