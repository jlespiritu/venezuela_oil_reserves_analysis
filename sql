## 📊 Venezuela Oil Reserves Dashboard

View my interactive Tableau dashboard below:
   https://public.tableau.com/app/profile/jeffrey.espiritu/vizzes
👉 https://public.tableau.com/app/profile/jeffrey.espiritu/viz/VenezuelaOilReserves/VenezuelasOilReserves
   https://public.tableau.com/app/profile/jeffrey.espiritu/viz/VenezuelaOilType/VenezuelasOilTypeAnalysis?publish=yes
-- =====================================================
-- Venezuela Oil Reserves Analysis
-- =====================================================
-- This script contains the cleaned tables and
-- aggregation tables used for analyzing Venezuelan
-- oil reservoirs. All numeric fields are converted
-- to proper data types, and aggregation tables are
-- prepped for analytics and visualization.
-- =====================================================


-- -----------------------------------------------------
-- Step 1: Cleaned Reservoir Table
-- Table: venezuela_oil_reserve_cleaned
-- Purpose:
--   Stores cleaned and standardized data of Venezuelan
--   oil reservoirs. Includes numeric fields for
--   proven and recoverable reserves, production
--   capacity, and other metadata.
-- -----------------------------------------------------

DROP TABLE IF EXISTS venezuela_oil_reserve_cleaned;

CREATE TABLE venezuela_oil_reserve_cleaned (
    reservoir_name              TEXT,
    basin_region                TEXT,
    location                    TEXT,

    proven_reserves_bbb         DECIMAL(10,2) DEFAULT NULL,
    estimated_recoverable_bbb   DECIMAL(10,2) DEFAULT NULL,
    production_capacity_bpd     BIGINT UNSIGNED DEFAULT NULL,

    oil_type                    LONGTEXT,
    status                      LONGTEXT,
    major_operators             LONGTEXT,

    year_discovered             BIGINT UNSIGNED DEFAULT NULL,
    notes                       TEXT
);


-- -----------------------------------------------------
-- Step 2: Aggregation by Status
-- Table: status_analysis
-- Purpose:
--   Summarizes total reservoirs, reserves, and
--   production capacity by operational status
--   (e.g., Producing, Shut-in).
-- -----------------------------------------------------

DROP TABLE IF EXISTS status_analysis;

CREATE TABLE status_analysis (
    status                      LONGTEXT,
    reservoir_count             BIGINT UNSIGNED NOT NULL DEFAULT 0,
    total_proven_reserves_bbb   DECIMAL(32,2) DEFAULT NULL,
    total_production_bpd        DECIMAL(43,0) DEFAULT NULL
);


-- -----------------------------------------------------
-- Step 3: Reservoir Performance
-- Table: reservoir_performance
-- Purpose:
--   Contains detailed performance metrics per
--   reservoir for analytical comparison.
-- -----------------------------------------------------

DROP TABLE IF EXISTS reservoir_performance;

CREATE TABLE reservoir_performance (
    reservoir_name              TEXT,
    basin_region                TEXT,
    location                    TEXT,

    proven_reserves_bbb         DECIMAL(10,2) DEFAULT NULL,
    estimated_recoverable_bbb   DECIMAL(10,2) DEFAULT NULL,
    production_capacity_bpd     BIGINT UNSIGNED DEFAULT NULL,

    status                      LONGTEXT
);


-- -----------------------------------------------------
-- Step 4: Aggregation by Operator
-- Table: operator_analysis
-- Purpose:
--   Summarizes reservoirs by major operating companies
--   including total reservoirs and total proven reserves.
-- -----------------------------------------------------

DROP TABLE IF EXISTS operator_analysis;

CREATE TABLE operator_analysis (
    major_operators              LONGTEXT,
    reservoir_count              BIGINT UNSIGNED NOT NULL DEFAULT 0,
    total_proven_reserves_bbb    DECIMAL(32,2) DEFAULT NULL
);


-- -----------------------------------------------------
-- Step 5: Aggregation by Oil Type
-- Table: oil_type_analysis
-- Purpose:
--   Aggregates reservoirs by oil type to show total
--   reserves and average production per type.
-- -----------------------------------------------------

DROP TABLE IF EXISTS oil_type_analysis;

CREATE TABLE oil_type_analysis (
    oil_type                    LONGTEXT,
    reservoir_count             BIGINT UNSIGNED NOT NULL DEFAULT 0,
    total_proven_reserves_bbb   DECIMAL(32,2) DEFAULT NULL,
    avg_production_bpd          DECIMAL(25,4) DEFAULT NULL
);


-- -----------------------------------------------------
-- Step 6: Aggregation by Year of Discovery
-- Table: discovery_analysis
-- Purpose:
--   Shows the total number of reservoirs and reserves
--   grouped by year discovered to analyze historical trends.
-- -----------------------------------------------------

DROP TABLE IF EXISTS discovery_analysis;

CREATE TABLE discovery_analysis (
    year_discovered             BIGINT UNSIGNED DEFAULT NULL,
    reservoir_count             BIGINT UNSIGNED NOT NULL DEFAULT 0,
    total_proven_reserves_bbb   DECIMAL(32,2) DEFAULT NULL
);


-- -----------------------------------------------------
-- Step 7: Aggregation by Basin Region
-- Table: basin_analysis
-- Purpose:
--   Aggregates reservoirs by basin region including
--   total reserves and production for regional analysis.
-- -----------------------------------------------------

DROP TABLE IF EXISTS basin_analysis;

CREATE TABLE basin_analysis (
    basin_region               TEXT,
    reservoir_count            BIGINT UNSIGNED NOT NULL DEFAULT 0,
    total_proven_reserves_bbb  DECIMAL(32,2) DEFAULT NULL,
    total_production_bpd       DECIMAL(43,0) DEFAULT NULL
);


-- =====================================================
-- End of Venezuela Oil Reserves Analysis Tables
-- =====================================================
-- Notes:
--   1. All aggregation tables are derived from
--      venezuela_oil_reserve_cleaned.
--   2. This script is ready to be used in MySQL 8.0+.
--   3. Comments provide step-by-step explanations
--      for documentation purposes.
-- =====================================================
