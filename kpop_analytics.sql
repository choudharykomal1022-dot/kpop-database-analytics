-- Create a brand new database container
CREATE DATABASE kpop_analytics;

USE kpop_analytics;

-- Create the Companies table 
CREATE TABLE companies (
    company_id   BIGINT NOT NULL AUTO_INCREMENT,
    company_name VARCHAR(150)    NOT NULL,
    PRIMARY KEY (company_id),
    UNIQUE KEY uq_company_name (company_name)
);

-- Create the Groups table with the temporary column
CREATE TABLE kpop_groups (
    group_id              BIGINT NOT NULL AUTO_INCREMENT,
    group_name            VARCHAR(150) NOT NULL,
    company_id            BIGINT DEFAULT NULL,
    status                VARCHAR(50),
    group_type            VARCHAR(50),
    paks                  INT              DEFAULT 0,
    music_show_awards     INT              DEFAULT 0,
    end_year_awards       INT              DEFAULT 0,
    physical_sales        BIGINT           DEFAULT 0,
    organic_youtube_views BIGINT           DEFAULT 0,
    debut_date            DATE,
    company_raw           VARCHAR(150), -- Temporary column to hold CSV text

    PRIMARY KEY (group_id),
    CONSTRAINT fk_company FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

--  Harvest unique company names into your empty companies table
INSERT IGNORE INTO companies (company_name)
SELECT DISTINCT TRIM(company_raw) 
FROM kpop_groups 
WHERE company_raw IS NOT NULL AND company_raw <> '';

--  Stamp the newly generated company IDs back into kpop_groups
UPDATE kpop_groups g
JOIN companies c ON TRIM(g.company_raw) = TRIM(c.company_name)
SET g.company_id = c.company_id;

--  Run the final verification check
SELECT
    COUNT(*)                                      AS total_rows,
    COUNT(company_id)                             AS rows_linked,
    COUNT(*) - COUNT(company_id)                  AS rows_still_null
FROM kpop_groups;

USE kpop_analytics;

ALTER TABLE kpop_groups DROP COLUMN company_raw;

-- Query 1: Sales Efficiency Ratio
SELECT
    g.group_name,
    g.status,
    g.organic_youtube_views,
    g.physical_sales,
    ROUND(g.physical_sales / g.organic_youtube_views, 4) AS sales_per_view_ratio
FROM kpop_groups g
WHERE g.organic_youtube_views > 0
  AND g.physical_sales > 0
ORDER BY sales_per_view_ratio DESC
LIMIT 15;

-- Query 2: Corporate Market Share Dominance
SELECT
    c.company_name,
    COUNT(g.group_id)               AS total_groups,
    SUM(g.physical_sales)           AS total_physical_sales,
    SUM(g.paks)                     AS total_paks,
    SUM(g.music_show_awards)        AS total_show_wins,
    SUM(g.end_year_awards)          AS total_year_end_awards,
    ROUND(AVG(g.physical_sales), 0) AS avg_sales_per_group
FROM companies c
INNER JOIN kpop_groups g ON c.company_id = g.company_id
GROUP BY c.company_name
ORDER BY total_physical_sales DESC;

-- Query 3: Market Risk & Lifespan Footprint
SELECT
    g.status,
    COUNT(g.group_id)                        AS group_count,
    SUM(g.physical_sales)                    AS total_physical_sales,
    ROUND(AVG(g.physical_sales), 0)          AS avg_physical_sales,
    ROUND(AVG(g.organic_youtube_views), 0)   AS avg_youtube_views,
    SUM(g.paks)                              AS total_paks,
    SUM(g.end_year_awards)                   AS total_year_end_awards
FROM kpop_groups g
LEFT JOIN companies c ON g.company_id = c.company_id
GROUP BY g.status
ORDER BY avg_physical_sales DESC;