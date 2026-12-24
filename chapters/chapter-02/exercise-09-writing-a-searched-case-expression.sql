/*
====================================================
CHAPTER 02 - T-SQL RECIPES
Exercise 09: Writing a Searched CASE Expression
====================================================

Objective:
You want to evaluate a series of Boolean expressions. When an expression is true, you want to specify a corresponding return value. Chapter 2 ■ Elementary Programming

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
Write a so-called searched CASE expression, which you can loosely think of as being similar to multiple
IF statements strung together. The following is a variation on the query from Recipe 2-9. This time, the
department name is evaluated in addition to other values, such as the department identifier and the first
letter of the department name.


SELECT DepartmentID, Name,
       CASE
          WHEN Name = 'Research and Development' THEN 'Room A'
          WHEN (Name = 'Sales and Marketing' OR DepartmentID = 10) THEN 'Room B'
          WHEN Name LIKE 'T%'THEN 'Room C'
       ELSE 'Room D' END AS ConferenceRoom
FROM HumanResources.Department;


    Execute this query, and your results should look as follows:



DepartmentID Name                                               ConferenceRoom
------------ --------------------------                         --------------
          12 Document Control                                   Room D
           1 Engineering                                        Room D
          16 Executive                                          Room D
          14 Facilities and Maintenance                         Room D
          10 Finance                                            Room B
...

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
