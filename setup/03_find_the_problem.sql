-- =============================================================================
-- DBDeux Data Engineer Quickstart: find a problem in the raw data (Step 1.3)
--
-- Before you run it, select a role that can read the raw data, and a warehouse.
-- =============================================================================

-- Change this line if your company used another name.
SET RAW_SCHEMA = 'DLH_RAW_TIMS_TACOS.PUBLIC';
SET SALES_TABLE = $RAW_SCHEMA || '.SALES_DAILY';

-- We expect one row per store, per day, per part of the day. Is that true?
SELECT TRANSACTION_DATE, STORE_ID, DAY_PART, NET_SALES, COUNT(*) AS COPIES
FROM IDENTIFIER($SALES_TABLE)
GROUP BY ALL
HAVING COUNT(*) > 1
ORDER BY TRANSACTION_DATE;

-- What do the copies do to total net sales?
SELECT
  (SELECT SUM(NET_SALES) FROM IDENTIFIER($SALES_TABLE)) AS RAW_NET_SALES,
  (SELECT SUM(NET_SALES) FROM (SELECT DISTINCT * FROM IDENTIFIER($SALES_TABLE))) AS NET_SALES_WITHOUT_COPIES,
  RAW_NET_SALES - NET_SALES_WITHOUT_COPIES AS OVERSTATED_BY;
