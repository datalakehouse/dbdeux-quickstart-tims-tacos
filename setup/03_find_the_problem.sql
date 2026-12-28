-- =============================================================================
-- DBDeux Data Engineer Quickstart: find a problem in the raw data (Step 1.3)
-- =============================================================================

USE ROLE ACCOUNTADMIN;
USE WAREHOUSE TACOS_TRAINING_WH;

-- We expect one row per store, per day, per part of the day. Is that true?
SELECT TRANSACTION_DATE, STORE_ID, DAY_PART, NET_SALES, COUNT(*) AS COPIES
FROM DLH_RAW_TIMS_TACOS.PUBLIC.SALES_DAILY
GROUP BY ALL
HAVING COUNT(*) > 1
ORDER BY TRANSACTION_DATE;

-- What do the copies do to total net sales?
SELECT
  (SELECT SUM(NET_SALES) FROM DLH_RAW_TIMS_TACOS.PUBLIC.SALES_DAILY) AS RAW_NET_SALES,
  (SELECT SUM(NET_SALES) FROM (SELECT DISTINCT * FROM DLH_RAW_TIMS_TACOS.PUBLIC.SALES_DAILY)) AS NET_SALES_WITHOUT_COPIES,
  RAW_NET_SALES - NET_SALES_WITHOUT_COPIES AS OVERSTATED_BY;
