-- =============================================================================
-- Project : SQL Data Analytics Project - Google Merchandise Store
-- Phase   : 4 - Modeling & Analysis
-- Purpose : Answer the business questions, one section per question.
-- Engine  : MySQL 8.0 (MySQL Workbench)
-- =============================================================================
USE gms_project;

-- FROM_UNIXTIME uses the time zone of the connection. Fixing it to UTC gives the
-- same result on every computer. Run this on every new connection.
SET time_zone = '+00:00';

-- Days are counted in Pacific Time, the time zone in which the source files are
-- cut. It is 7 hours behind UTC until 2016-11-06 09:00 UTC (1478422800) and
-- 8 hours behind after that, when daylight saving time ends.

-- -----------------------------------------------------------------------------
-- 1. Website engagement by day
-- -----------------------------------------------------------------------------
-- 1a. Unique sessions per date
--     Result: 92 dates, from 2016-10-01 to 2016-12-31
SELECT
    COUNT(DISTINCT(CONCAT(fullvisitorid, '-', visitid))) AS sessions,
    DATE_FORMAT(FROM_UNIXTIME(date) - INTERVAL IF(date < 1478422800, 7, 8) HOUR, '%Y-%m-%d') AS fecha
FROM gms_project.data_combined
GROUP BY fecha
ORDER BY fecha ASC;

-- 1b. Unique sessions per day of the week
--     Result: Tuesday 17,055 | Monday 17,018 | ... | Saturday 9,910
SELECT
    DAYNAME(fecha) AS weekday,
    COUNT(DISTINCT unique_session_id) AS sessions
FROM (
    -- Step 1: one row per session and day
    SELECT
        DATE_FORMAT(FROM_UNIXTIME(date) - INTERVAL IF(date < 1478422800, 7, 8) HOUR, '%Y-%m-%d') AS fecha,
        CONCAT(fullvisitorid, '-', visitid) AS unique_session_id
    FROM gms_project.data_combined
    GROUP BY fecha, unique_session_id
) AS sesiones_por_dia
-- Step 2: count the sessions of each day of the week
GROUP BY weekday
ORDER BY sessions DESC;

-- -----------------------------------------------------------------------------
-- 2. Website engagement and monetization by day
--    A conversion is a session with at least one transaction.
--    Result: Monday converts best (3.46%) and Saturday worst (2.33%)
-- -----------------------------------------------------------------------------
SELECT
    DAYNAME(fecha) AS weekday,
    COUNT(DISTINCT unique_session_id) AS sessions,
    SUM(converted) AS conversions,
    ((SUM(converted) / COUNT(DISTINCT unique_session_id)) * 100) AS conversion_rate
FROM (
    SELECT
        DATE_FORMAT(FROM_UNIXTIME(date) - INTERVAL IF(date < 1478422800, 7, 8) HOUR, '%Y-%m-%d') AS fecha,
        CONCAT(fullvisitorid, '-', visitid) AS unique_session_id,
        CASE
            WHEN transactions >= 1 THEN 1
            ELSE 0
        END AS converted
    FROM gms_project.data_combined
    GROUP BY unique_session_id, converted, fecha
) t1
GROUP BY weekday
ORDER BY sessions DESC;
