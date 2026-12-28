-- =============================================================================
-- DBDeux Data Engineer Quickstart: load the raw files (Module 1, Step 1.2)
--
-- First upload data/locations.csv and data/sales_daily.csv to the stage
-- DLH_RAW_TIMS_TACOS.PUBLIC.TACOS_FILES. Then run this whole file.
-- It empties both tables first, so it is safe to run again.
-- =============================================================================

USE ROLE ACCOUNTADMIN;
USE WAREHOUSE TACOS_TRAINING_WH;

TRUNCATE TABLE DLH_RAW_TIMS_TACOS.PUBLIC.LOCATIONS;
TRUNCATE TABLE DLH_RAW_TIMS_TACOS.PUBLIC.SALES_DAILY;

COPY INTO DLH_RAW_TIMS_TACOS.PUBLIC.LOCATIONS
  FROM @DLH_RAW_TIMS_TACOS.PUBLIC.TACOS_FILES
  PATTERN = '.*locations[.]csv.*'
  FILE_FORMAT = (TYPE = CSV SKIP_HEADER = 1 FIELD_OPTIONALLY_ENCLOSED_BY = '"')
  FORCE = TRUE;

COPY INTO DLH_RAW_TIMS_TACOS.PUBLIC.SALES_DAILY
  FROM @DLH_RAW_TIMS_TACOS.PUBLIC.TACOS_FILES
  PATTERN = '.*sales_daily[.]csv.*'
  FILE_FORMAT = (TYPE = CSV SKIP_HEADER = 1 FIELD_OPTIONALLY_ENCLOSED_BY = '"')
  FORCE = TRUE;

-- Expected: LOCATIONS 40, SALES_DAILY 49929
SELECT 'LOCATIONS' AS TABLE_NAME, COUNT(*) AS ROW_COUNT FROM DLH_RAW_TIMS_TACOS.PUBLIC.LOCATIONS
UNION ALL
SELECT 'SALES_DAILY', COUNT(*) FROM DLH_RAW_TIMS_TACOS.PUBLIC.SALES_DAILY
ORDER BY TABLE_NAME;
