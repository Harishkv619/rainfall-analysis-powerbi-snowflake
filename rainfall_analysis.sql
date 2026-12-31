CREATE DATABASE IF NOT EXISTS PowerBI;
CREATE SCHEMA IF NOT EXISTS PowerBI.PBI_Data;
USE SCHEMA PowerBI.PBI_Data;

CREATE TABLE IF NOT EXISTS PBI_Dataset (
  Year INT, Location STRING, Area INT,
  Rainfall FLOAT, Temperature FLOAT, Soil_type STRING,
  Irrigation STRING, yeilds INT, Humidity FLOAT,
  Crops STRING, price INT, Season STRING
);
-- Load the CSV into PBI_Dataset through the Snowflake web interface.

CREATE TABLE agriculture AS SELECT * FROM PBI_Dataset;

-- Course exercise adjustments
UPDATE agriculture SET rainfall = 1.1 * rainfall;
UPDATE agriculture SET area = 0.9 * area;

ALTER TABLE agriculture ADD year_group STRING;
UPDATE agriculture SET year_group = 'Y1' WHERE year BETWEEN 2004 AND 2009;
UPDATE agriculture SET year_group = 'Y2' WHERE year BETWEEN 2010 AND 2015;
UPDATE agriculture SET year_group = 'Y3' WHERE year BETWEEN 2016 AND 2019;

ALTER TABLE agriculture ADD rainfall_groups STRING;
UPDATE agriculture SET rainfall_groups = 'Low' WHERE rainfall >= 255 AND rainfall < 1200;
UPDATE agriculture SET rainfall_groups = 'Medium' WHERE rainfall >= 1200 AND rainfall < 2800;
UPDATE agriculture SET rainfall_groups = 'High' WHERE rainfall >= 2800;

-- Data quality check
SELECT COUNT(*) AS total_rows,
       COUNT_IF(temperature > 50) AS suspect_rows,
       COUNT_IF(temperature <= 50) AS plausible_rows
FROM PBI_Dataset;
