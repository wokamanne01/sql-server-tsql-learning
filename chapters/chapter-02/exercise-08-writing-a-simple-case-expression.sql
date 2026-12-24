/*
====================================================
CHAPTER 02 - T-SQL RECIPES
Exercise 08: Writing a Simple CASE Expression
====================================================

Objective:
You have a scalar expression, table column, or variable that can take on a well-defined set of possible values. You want to specify an output value for each possible input value. For example, you want to translate department names into conference room assignments.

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
Write a CASE expression associating each value with its own code path. Optionally, include an ELSE clause to
provide a code path for any unexpected values.
    For example, the following code block uses CASE to assign departments to specific conference rooms.
Departments not specifically named are lumped together by the ELSE clause into Room D.

SELECT DepartmentID AS DeptID, Name, GroupName,
       CASE GroupName
          WHEN 'Research and Development' THEN 'Room A'
          WHEN 'Sales and Marketing' THEN 'Room B'
          WHEN 'Manufacturing' THEN 'Room C'
       ELSE 'Room D'
       END AS ConfRoom
FROM HumanResources.Department;


     Results from this query show the different conference room assignments as specified in the
CASE expression.



DeptID Name                         GroupName                              ConfRoom
------ -----------                  ------------------------               ---------
     1 Engineering                  Research and Development               Room A
     2 Tool Design                  Research and Development               Room A
     3 Sales                        Sales and Marketing                    Room B
     4 Marketing                    Sales and Marketing                    Room B
     5 Purchasing                   Inventory Management                   Room D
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
