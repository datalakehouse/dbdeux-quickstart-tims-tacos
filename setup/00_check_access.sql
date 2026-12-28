-- =============================================================================
-- DBDeux Data Engineer Quickstart: check what we already have (Step 1.1)
--
-- Use this if you have a company Snowflake account and someone has already
-- loaded the raw data and created an empty analytics database for you.
-- Before you run it, select the role and warehouse you will use in DBDeux.
--
-- It creates one empty schema named DBDEUX_ACCESS_CHECK, then drops it.
-- =============================================================================

-- Change these two lines if your company used other names.
SET RAW_SCHEMA = 'DLH_RAW_TIMS_TACOS.PUBLIC';
SET ANALYTICS_DATABASE = 'DLH_TIMS_TACOS_ANALYTICS';

-- 1. Can we read the raw data? We expect 40 and 49,929.
SET LOCATIONS_TABLE = $RAW_SCHEMA || '.LOCATIONS';
SET SALES_TABLE = $RAW_SCHEMA || '.SALES_DAILY';
SELECT 'LOCATIONS' AS TABLE_NAME, COUNT(*) AS ROW_COUNT FROM IDENTIFIER($LOCATIONS_TABLE)
UNION ALL
SELECT 'SALES_DAILY', COUNT(*) FROM IDENTIFIER($SALES_TABLE)
ORDER BY TABLE_NAME;

-- 2. Can we create schemas in the analytics database? dbt needs to.
SET CHECK_SCHEMA = $ANALYTICS_DATABASE || '.DBDEUX_ACCESS_CHECK';
CREATE SCHEMA IDENTIFIER($CHECK_SCHEMA);
DROP SCHEMA IDENTIFIER($CHECK_SCHEMA);

-- 3. The values we enter in DBDeux in Module 2. Write them down.
SELECT
  CURRENT_ORGANIZATION_NAME() || '-' || CURRENT_ACCOUNT_NAME() AS ACCOUNT,
  CURRENT_USER() AS USERNAME,
  CURRENT_ROLE() AS ROLE_NAME,
  CURRENT_WAREHOUSE() AS WAREHOUSE,
  $ANALYTICS_DATABASE AS DATABASE_NAME;
