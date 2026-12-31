# Rainfall & Agriculture Analysis (Snowflake + Power BI)

A four-page Power BI report on 3,158 agriculture records, prepared with Snowflake SQL. Built while following Section 39 of Krish Naik's Data Analyst Bootcamp on Udemy.

## Tools
Snowflake, SQL, Power BI Desktop

## Process
1. Loaded the CSV into Snowflake through the web interface.
2. Created a working copy, leaving the original table unchanged.
3. Added `year_group` and `rainfall_groups` columns.
4. Imported the result into Power BI and built Rainfall, Temperature, Humidity and Yield pages.

The course uses AWS S3 for loading. I set up the bucket, IAM role and storage integration, but the connection did not validate, so S3 is not part of this pipeline.

## Data notes
- As a course exercise, rainfall values were increased by 10% and area reduced by 10%. Rainfall figures are therefore not real measurements.
- 767 of 3,158 records (about 24%) had temperature above 50, treated as data errors. They are excluded on the Temperature page only. This removes Bangalore from that page.

## Observations (this dataset only)
- Average yield is highest for Cotton and lowest for Cocoa. Yield units are not specified, and crops may not be directly comparable.
- By season, average yield is highest in Rabi, then Zaid, then Kharif.
- By location, average yield is highest in Kodagu and lowest in Davangere.
- Average humidity is nearly flat (about 55 to 56) across year, season, crop and location.

## Dashboard
![Rainfall](screenshots/04_rainfall.png)
![Temperature](screenshots/05_temperature.png)
![Humidity](screenshots/06_humidity.png)
![Yield](screenshots/07_yield.png)
