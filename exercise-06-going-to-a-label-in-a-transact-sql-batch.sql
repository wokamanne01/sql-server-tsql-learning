/*
CHAPTER 02 - EXERCISE 06: Going to a Label in a Transact-SQL Batch
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You want to label a specific point in a T-SQL batch. Then you want the ability to have processing jump directly to that point in the code that you have identified by your label.

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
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

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
