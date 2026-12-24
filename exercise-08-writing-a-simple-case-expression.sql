/*
CHAPTER 02 - EXERCISE 08: Writing a Simple CASE Expression
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You have a scalar expression, table column, or variable that can take on a well-defined set of possible values. You want to specify an output value for each possible input value. For example, you want to translate department names into conference room assignments.

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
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

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
