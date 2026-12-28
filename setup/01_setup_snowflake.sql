-- =============================================================================
-- DBDeux Data Engineer Quickstart: Snowflake setup (Module 1, Step 1.1)
--
-- Use this if you have a new trial account, or if you are the Snowflake
-- administrator preparing the course for a team. Run it once, as ACCOUNTADMIN.
-- If someone has already prepared Snowflake for you, use 00_check_access.sql.
--
-- It creates only the objects listed here:
--   1 warehouse   TACOS_TRAINING_WH
--   2 databases   DLH_RAW_TIMS_TACOS, DLH_TIMS_TACOS_ANALYTICS
--   1 role        TACOS_TRAINING_ROLE
--   1 user        TACOS_TRAINING_USER (for DBDeux, signs in with a private key)
-- =============================================================================

USE ROLE ACCOUNTADMIN;

-- The compute that runs our queries. It stops after 60 seconds without work.
CREATE WAREHOUSE IF NOT EXISTS TACOS_TRAINING_WH
  WAREHOUSE_SIZE = 'XSMALL'
  AUTO_SUSPEND = 60
  AUTO_RESUME = TRUE
  INITIALLY_SUSPENDED = TRUE;

-- Raw data arrives here. DBDeux only reads it.
CREATE DATABASE IF NOT EXISTS DLH_RAW_TIMS_TACOS;

-- Everything we build lands here.
CREATE DATABASE IF NOT EXISTS DLH_TIMS_TACOS_ANALYTICS;

-- The role holds the permissions. The user is who DBDeux signs in as.
CREATE ROLE IF NOT EXISTS TACOS_TRAINING_ROLE;
CREATE USER IF NOT EXISTS TACOS_TRAINING_USER
  TYPE = SERVICE
  DEFAULT_ROLE = TACOS_TRAINING_ROLE
  DEFAULT_WAREHOUSE = TACOS_TRAINING_WH;
GRANT ROLE TACOS_TRAINING_ROLE TO USER TACOS_TRAINING_USER;
GRANT ROLE TACOS_TRAINING_ROLE TO ROLE SYSADMIN;

-- Permission to use the compute.
GRANT USAGE ON WAREHOUSE TACOS_TRAINING_WH TO ROLE TACOS_TRAINING_ROLE;

-- Raw database: read only.
GRANT USAGE ON DATABASE DLH_RAW_TIMS_TACOS TO ROLE TACOS_TRAINING_ROLE;
GRANT USAGE ON SCHEMA DLH_RAW_TIMS_TACOS.PUBLIC TO ROLE TACOS_TRAINING_ROLE;
GRANT SELECT ON FUTURE TABLES IN SCHEMA DLH_RAW_TIMS_TACOS.PUBLIC TO ROLE TACOS_TRAINING_ROLE;

-- Analytics database: read it, and create our own schemas in it.
GRANT USAGE, CREATE SCHEMA ON DATABASE DLH_TIMS_TACOS_ANALYTICS TO ROLE TACOS_TRAINING_ROLE;
GRANT USAGE ON SCHEMA DLH_TIMS_TACOS_ANALYTICS.PUBLIC TO ROLE TACOS_TRAINING_ROLE;

-- The two raw tables, and a stage: a folder in Snowflake for the files we upload.
CREATE TABLE IF NOT EXISTS DLH_RAW_TIMS_TACOS.PUBLIC.LOCATIONS (
  STORE_ID        VARCHAR,
  STORE_NAME      VARCHAR,
  STREET_ADDRESS  VARCHAR,
  CITY            VARCHAR,
  STATE_PROVINCE  VARCHAR,
  POSTAL_CODE     VARCHAR,
  COUNTRY         VARCHAR,
  REGION          VARCHAR,
  LATITUDE        NUMBER(9,4),
  LONGITUDE       NUMBER(9,4),
  SQUARE_FOOTAGE  INTEGER,
  DRIVE_THRU      VARCHAR,
  DINE_IN_SEATS   INTEGER,
  OPENED_DATE     DATE,
  MANAGER_NAME    VARCHAR
);

CREATE TABLE IF NOT EXISTS DLH_RAW_TIMS_TACOS.PUBLIC.SALES_DAILY (
  TRANSACTION_DATE       DATE,
  STORE_ID               VARCHAR,
  DAY_PART               VARCHAR,
  GROSS_SALES            NUMBER(12,2),
  DISCOUNT_TOTAL         NUMBER(12,2),
  PROMO_DISCOUNT_AMOUNT  NUMBER(12,2),
  TAX_TOTAL              NUMBER(12,2),
  NET_SALES              NUMBER(12,2),
  TICKET_COUNT           INTEGER,
  ITEM_COUNT             INTEGER,
  LOYALTY_TICKET_COUNT   INTEGER
);

CREATE STAGE IF NOT EXISTS DLH_RAW_TIMS_TACOS.PUBLIC.TACOS_FILES;

SELECT 'Setup complete' AS STATUS;
