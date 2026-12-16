# OTT Content & Viewer Analytics

A data analysis project using Python, SQL, MySQL, and Power BI to explore Netflix Movies and TV Shows catalogue data.

## Project Overview

This project focuses on analyzing a public Netflix Movies and TV Shows catalogue dataset to identify content distribution, release trends, popular genres, ratings, countries, movie durations, and TV show seasons.

The project involves data cleaning, transformation, SQL analysis, database management, and interactive dashboard development.

**Note:** This project uses catalogue data only. It does not contain actual Netflix viewer activity, watch history, or viewing behaviour.

## Tools & Technologies

- Python
- Pandas
- Google Colab
- SQL
- MySQL
- Power BI

## Dataset

The project uses a public Netflix Movies and TV Shows catalogue dataset.

- Original records: 8,807
- Original columns: 12
- Columns after transformation: 14
- Content types: Movies and TV Shows

## Data Cleaning & Transformation

Data cleaning and preparation were performed using Python and Pandas.

Key steps:
- Handled missing values in director, cast, and country columns.
- Corrected inconsistencies between rating and duration fields.
- Converted the date-added column into a date format.
- Extracted duration values and duration units.
- Checked for duplicate records.
- Prepared the data for SQL analysis and visualization.

## SQL Analysis

SQL queries were used to analyze:
- Total movies and TV shows.
- Content distribution by type.
- Content release trends.
- Top genres and countries.
- Content ratings.
- Movie duration and TV show seasons.

## Power BI Dashboard
![OTT Content & Viewer Analytics Dashboard](OTT_Dashboard.png)
An interactive dashboard was developed to visualize the analysis.

Dashboard features:
- KPI cards for total titles, movies, TV shows, and release years.
- OTT content distribution.
- Content release trends.
- Top 10 content genres.
- Content ratings distribution.
- Top 10 countries by content.
- Movie duration analysis.
- TV show seasons analysis.
- Interactive slicers for content type, release year, and content rating.

## Key Findings

- Total catalogue titles: 8,807.
- Movies: 6,131.
- TV Shows: 2,676.
- 2018 was the peak release year, with 1,147 titles.
- International Movies was the most frequent genre category in the dataset.

## Project Files

| File | Description |
|---|---|
| `OTT_Content_Viewer_Analytics.ipynb` | Python data cleaning and analysis notebook |
| `ott_analysis.sql` | SQL queries for data analysis |
| `import_to_mysql.py` | Python script to import cleaned data into MySQL |
| `OTT_Content_Viewer_Analytics.pbix` | Interactive Power BI dashboard |

*Note: The notebook filename above is illustrative. Use the exact filename uploaded to GitHub.*

## How to Run

1. Download or clone this repository.
2. Obtain the public Netflix catalogue dataset separately.
3. Run the Python notebook to clean and prepare the data.
4. Save the cleaned CSV as `netflix_cleaned.csv` in the expected local project folder.
5. Create the `ott_analytics` database in MySQL.
6. Run `import_to_mysql.py` to import the cleaned data.
7. Execute the SQL queries in `ott_analysis.sql`.
8. Open the Power BI file and configure the MySQL connection if required.

## Project Objective

This project was developed to gain practical experience in data analytics, including data cleaning, SQL querying, database management, data visualization, and analytical reporting.
