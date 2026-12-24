/*
CHAPTER 02 - EXERCISE 09: Writing a Searched CASE Expression
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You want to evaluate a series of Boolean expressions. When an expression is true, you want to specify a corresponding return value. Chapter 2 ■ Elementary Programming

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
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

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
