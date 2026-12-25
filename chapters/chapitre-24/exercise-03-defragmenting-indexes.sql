/*
============================================================
Chapter 24: Defragmenting Indexes
Exercise 03: Defragmenting Indexes
============================================================
Objective:
In addition to the many indexes that need to be rebuilt, you have determined that several need to be defragmented.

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
Use ALTER INDEX REORGANIZE to reduce fragmentation on the leaf level of an index (clustered or
nonclustered), forcing the physical order of the database pages to match the logical order. During this
reorganization process, the indexes are also compacted based on the fill factor, resulting in freed space

ALTER INDEX { indexname | ALL } ON <object> { REORGANIZE
[ PARTITION = partition_number ]
[ WITH ( LOB_COMPACTION = { ON | OFF } ) ] }

-- Reorganize a specific index
USE AdventureWorks2014;
GO
ALTER INDEX PK_TransactionHistory_TransactionID
ON Production.TransactionHistory
REORGANIZE;
-- Reorganize all indexes for a table
-- Compact large object data types
USE AdventureWorks2014;
GO
ALTER INDEX ALL
ON HumanResources.JobCandidate
REORGANIZE
WITH (LOB_COMPACTION = ON);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Defragmenting Indexes
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
