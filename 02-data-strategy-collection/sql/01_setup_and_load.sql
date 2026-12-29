-- =============================================================================
-- Project : SQL Data Analytics Project - Google Merchandise Store
-- Phase   : 2 - Data Strategy & Collection
-- Purpose : Create the database, load the three monthly CSV files and
--           combine them into a single table for analysis.
-- Engine  : MySQL 8.0 (MySQL Workbench)
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Database
-- -----------------------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS gms_project;
USE gms_project;

-- -----------------------------------------------------------------------------
-- 2. Monthly tables (one per CSV)
--    Data types are chosen by meaning, not by how the value looks:
--    - fullvisitorid is an identifier, not a quantity -> text. As a number it
--      would lose leading zeros, and some values exceed the BIGINT maximum.
--    - transactionrevenue reaches 7,003,500,000 (revenue x 10^6) and does
--      not fit in INT -> BIGINT.
--    - date / visitid are Unix timestamps (seconds) -> BIGINT.
-- -----------------------------------------------------------------------------
DROP TABLE IF EXISTS data_10, data_11, data_12, data_combined;

CREATE TABLE data_10 (
  fullvisitorid      VARCHAR(25),
  visitid            BIGINT,
  date               BIGINT,
  channelGrouping    VARCHAR(50),
  visits             INT,
  pageviews          INT,
  timeonsite         INT,
  bounces            INT,
  transactions       INT,
  transactionrevenue BIGINT,
  newvisits          INT,
  timeonscreen       INT,
  sessionqualitydim  INT,
  source             VARCHAR(255),
  medium             VARCHAR(50),
  adcontent          VARCHAR(255),
  operatingSystem    VARCHAR(50),
  isMobile           VARCHAR(5),
  deviceCategory     VARCHAR(20),
  region             VARCHAR(100),
  country            VARCHAR(50),
  continent          VARCHAR(50),
  subcontinent       VARCHAR(50)
);

CREATE TABLE data_11 LIKE data_10;
CREATE TABLE data_12 LIKE data_10;

-- -----------------------------------------------------------------------------
-- 3. Load the CSV files
--    Files must be in the folder returned by:
--    SHOW VARIABLES LIKE 'secure_file_priv';
-- -----------------------------------------------------------------------------
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/data_oct.csv'
INTO TABLE data_10
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/data_nov.csv'
INTO TABLE data_11
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/data_dec.csv'
INTO TABLE data_12
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

-- -----------------------------------------------------------------------------
-- 4. Combine the three months into one table
--    UNION ALL keeps every row: duplicates are investigated during data
--    exploration instead of being silently removed (UNION would remove them).
-- -----------------------------------------------------------------------------
CREATE TABLE data_combined AS (
  SELECT * FROM data_10
  UNION ALL
  SELECT * FROM data_11
  UNION ALL
  SELECT * FROM data_12
);

-- -----------------------------------------------------------------------------
-- 5. Validation: row counts must match the source CSV files
--    Expected: data_10 = 31,118 | data_11 = 30,248 | data_12 = 37,735
--              data_combined = 99,101
-- -----------------------------------------------------------------------------
SELECT 'data_10' AS table_name, COUNT(*) AS total_rows FROM data_10
UNION ALL SELECT 'data_11', COUNT(*) FROM data_11
UNION ALL SELECT 'data_12', COUNT(*) FROM data_12
UNION ALL SELECT 'data_combined', COUNT(*) FROM data_combined;
