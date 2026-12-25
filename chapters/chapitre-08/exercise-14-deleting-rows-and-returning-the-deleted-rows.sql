/*
============================================================
Chapter 08: Deleting Rows and Returning the Deleted Rows
Exercise 14: Deleting Rows and Returning the Deleted Rows
============================================================
Objective:
You need to delete a number of rows from a table and return the ID of the deleted rows to the client application.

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
SELECT *
INTO   HumanResources.Example_JobCandidate
FROM   HumanResources.JobCandidate ;

DELETE
FROM   HumanResources.Example_JobCandidate
OUTPUT deleted.JobCandidateID
WHERE  JobCandidateID < 5 ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Deleting Rows and Returning the Deleted Rows
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
