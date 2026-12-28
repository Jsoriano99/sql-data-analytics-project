-- =============================================================================
-- Project : SQL Data Analytics Project - Google Merchandise Store
-- Phase   : 4 - Modeling & Analysis
-- Purpose : Answer the business questions, one section per question.
-- Engine  : MySQL 8.0 (MySQL Workbench)
-- =============================================================================
USE gms_project;

-- All results by day are in UTC. Run this on every new connection: without it,
-- FROM_UNIXTIME uses the time zone of the computer and the days change.
SET time_zone = '+00:00';

-- -----------------------------------------------------------------------------
-- 1. Website engagement by day
-- -----------------------------------------------------------------------------
-- 1a. Unique sessions per date
--     In UTC the last hours of December 31 (Pacific Time) fall on 2017-01-01.
SELECT
    COUNT(DISTINCT(CONCAT(fullvisitorid, '-', visitid))) AS sessions,
    DATE_FORMAT(FROM_UNIXTIME(date), '%Y-%m-%d') AS fecha
FROM gms_project.data_combined
GROUP BY fecha
ORDER BY fecha ASC;

-- 1b. Unique sessions per day of the week
SELECT
    DAYNAME(fecha) AS weekday,
    COUNT(DISTINCT unique_session_id) AS sessions
FROM (
    -- Step 1: one row per session and day
    SELECT
        DATE_FORMAT(FROM_UNIXTIME(date), '%Y-%m-%d') AS fecha,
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
-- -----------------------------------------------------------------------------
SELECT
    DAYNAME(fecha) AS weekday,
    COUNT(DISTINCT unique_session_id) AS sessions,
    SUM(converted) AS conversions,
    ((SUM(converted) / COUNT(DISTINCT unique_session_id)) * 100) AS conversion_rate
FROM (
    SELECT
        DATE_FORMAT(FROM_UNIXTIME(date), '%Y-%m-%d') AS fecha,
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
