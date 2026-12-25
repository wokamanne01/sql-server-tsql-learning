/*
============================================================
Chapter 24: Rebuilding Indexes
Exercise 02: Rebuilding Indexes
============================================================
Objective:
After analyzing fragmentation levels of your indexes, you have determined that many indexes need to be rebuilt.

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
ALTER INDEX  {  index_name  |  ALL  }
        ON  <object>
        {       REBUILD
        [  [  WITH  (  <rebuild_index_option>  [  ,...n  ]  )  ]
        |  [  PARTITION  =  partition_number
[  WITH  (  <single_partition_rebuild_index_option>
        [  ,...n  ]  )
        ]
        ]
        ]
        }

-- Rebuild a specific index
USE AdventureWorks2014;
GO
ALTER INDEX PK_ShipMethod_ShipMethodID ON Purchasing.ShipMethod REBUILD;

-- Rebuild all indexes on a specific table
USE AdventureWorks2014;
GO
ALTER INDEX ALL
ON Purchasing.PurchaseOrderHeader REBUILD;

-- Rebuild an index, while keeping it available -- for queries (requires Enterprise Edition)
USE AdventureWorks2014;
GO
ALTER INDEX PK_ProductReview_ProductReviewID
ON Production.ProductReview REBUILD WITH (ONLINE = ON);

-- Rebuild an index, using a new fill factor and -- sorting in tempdb
USE AdventureWorks2014;
GO
ALTER INDEX PK_TransactionHistory_TransactionID
ON Production.TransactionHistory REBUILD WITH (FILLFACTOR = 75, SORT_IN_TEMPDB = ON);

-- Rebuild an index with page-level data compression enabled
USE AdventureWorks2014;
GO
ALTER INDEX PK_ShipMethod_ShipMethodID
ON Purchasing.ShipMethod REBUILD WITH (DATA_COMPRESSION = PAGE);

-- Rebuild an index with low priority wait
USE AdventureWorks2014;
GO
ALTER INDEX PK_ShipMethod_ShipMethodID
ON Purchasing.ShipMethod
REBUILD WITH (ONLINE = ON (
    WAIT_AT_LOW_PRIORITY ( MAX_DURATION = 2 MINUTES, ABORT_AFTER_WAIT = SELF )
    ));

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Rebuilding Indexes
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
