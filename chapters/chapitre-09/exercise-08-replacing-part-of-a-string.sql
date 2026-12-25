/*
============================================================
Chapter 09: Replacing Part of a String
Exercise 08: Replacing Part of a String
============================================================
Objective:
You need to replace all instances of a string value within a larger string value. For example, the name of a product has changed and you must update product descriptions with the new product name.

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
SELECT REPLACE('The Classic Roadie is a stunning example of the bikes that AdventureWorks
have been producing for years – Order your classic Roadie today and experience
AdventureWorks history.', 'Classic', 'Vintage');

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Replacing Part of a String
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
