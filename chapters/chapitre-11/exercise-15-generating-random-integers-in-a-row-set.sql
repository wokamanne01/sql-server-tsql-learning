/*
============================================================
Chapter 11: Generating Random Integers in a Row Set
Exercise 15: Generating Random Integers in a Row Set
============================================================
Objective:
You want each row returned by a query to include a random integer value. You further want to specify the range within which those random values will fall. For example, you want to generate a random number between 900 and 1,000 for each prod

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
DECLARE @rmin int, @rmax int;
SET @rmin = 900;
SET @rmax = 1000;
SELECT Name,
       CAST(RAND(CHECKSUM(NEWID())) * (@rmax-@rmin) AS INT) + @rmin
FROM Production.Product;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Generating Random Integers in a Row Set
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
