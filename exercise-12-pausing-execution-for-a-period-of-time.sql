/*
CHAPTER 02 - EXERCISE 12: Pausing Execution for a Period of Time
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You want to pause execution for an amount of time or until a given time of day.

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
Execute the WAITFOR statement For example, you can delay for a specific number of hours, minutes, and
seconds:


WAITFOR DELAY '00:00:10';
BEGIN
   SELECT TransactionID, Quantity
   FROM Production.TransactionHistory;
END;


    You can also wait until a specific time is reached, as in this next example:


WAITFOR TIME '12:22:00';
BEGIN
   SELECT COUNT(*)
   FROM Production.TransactionHistory;
END;


    The query in this example will execute at 22 minutes past noon.

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
