/*
====================================================
CHAPTER 02 - T-SQL RECIPES
Exercise 06: Going to a Label in a Transact-SQL Batch
====================================================

Objective:
You want to label a specific point in a T-SQL batch. Then you want the ability to have processing jump directly to that point in the code that you have identified by your label.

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
Create a label using the following syntax, which is simply to provide a label name followed by a colon:


LabelName:


    Then write a GOTO statement to branch directly to the point in the code that you have labeled. Here’s an
example:


GOTO LabelName;


    The following example checks whether a department name is already in use by an existing department.
If so, the INSERT is bypassed using GOTO. If not, the INSERT is performed.


DECLARE @Name nvarchar(50) = 'Engineering';
DECLARE @GroupName nvarchar(50) = 'Research and Development';
DECLARE @Exists bit = 0;

IF EXISTS (
   SELECT Name
   FROM HumanResources.Department
   WHERE Name = @Name)
BEGIN
   SET @Exists = 1;
   GOTO SkipInsert;
END;


INSERT INTO HumanResources.Department
   (Name, GroupName)
   VALUES(@Name , @GroupName);


SkipInsert: IF @Exists = 1
BEGIN
   PRINT @Name + ' already exists in HumanResources.Department';
END
ELSE
BEGIN
  PRINT 'Row added';
END;


    There is, in fact, a department named Engineering defined in the example database. So if you execute
this code example, you should get the following result:



Engineering already exists in HumanResources.Department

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
