-- =============================================================================
-- Project : SQL Data Analytics Project - Google Merchandise Store
-- Phase   : 3 - Data Preparation & Exploration
-- Purpose : Check completeness and find the key that identifies a session.
-- Engine  : MySQL 8.0 (MySQL Workbench)
-- =============================================================================
USE gms_project;

-- FROM_UNIXTIME uses the session time zone. Run this on every new connection.
SET time_zone = '+00:00';

-- -----------------------------------------------------------------------------
-- 1. First look at the data
-- -----------------------------------------------------------------------------
SELECT * FROM gms_project.data_combined LIMIT 5;

-- -----------------------------------------------------------------------------
-- 2. Missing values in visitid
--    Result: 99,101 | 99,101 -> no nulls
-- -----------------------------------------------------------------------------
SELECT COUNT(*) AS total_rows, COUNT(visitid) AS non_null_rows
FROM gms_project.data_combined;

-- -----------------------------------------------------------------------------
-- 3. Is visitid unique on its own?
--    Result: no, 98,129 different values in 99,101 rows
-- -----------------------------------------------------------------------------
SELECT COUNT(visitid) AS total_rows, COUNT(DISTINCT(visitid)) AS unique_visitid
FROM gms_project.data_combined;

SELECT visitid, COUNT(*) AS total_rows
FROM gms_project.data_combined
GROUP BY visitid
HAVING COUNT(*) > 1
LIMIT 5;

-- -----------------------------------------------------------------------------
-- 4. Is visitid + fullvisitorid unique?
--    Result: only 2 keys are repeated, twice each
-- -----------------------------------------------------------------------------
SELECT visitid, fullvisitorid, COUNT(*) AS total_rows
FROM gms_project.data_combined
GROUP BY visitid, fullvisitorid
HAVING COUNT(*) > 1
LIMIT 5;

-- -----------------------------------------------------------------------------
-- 5. Inspect the repeated keys in Pacific Time (7 hours behind UTC until
--    2016-11-06 09:00 UTC, which is 1478422800, and 8 hours after that)
--    Result: 2016-10-31 23:58:48 and 2016-11-01 00:00:00
--            2016-11-30 23:55:25 and 2016-12-01 00:00:17
--    Visits split at midnight, not duplicates: nothing is deleted.
-- -----------------------------------------------------------------------------
SELECT
    CONCAT(fullvisitorid, '-', visitid) AS unique_session_id,
    DATE_FORMAT(FROM_UNIXTIME(date) - INTERVAL IF(date < 1478422800, 7, 8) HOUR, '%Y-%m-%d %H:%i:%s') AS date,
    COUNT(*) AS total_rows
FROM gms_project.data_combined
GROUP BY 1, 2
HAVING unique_session_id IN ('0368176022600320212-1477983528', '4961200072408009421-1480578925')
ORDER BY 1, 2;
