# Electric Vehicle Market Analysis (2026)

An end-to-end data analytics project exploring electric vehicle (EV)
sales, pricing, driving range, battery capacity, charging speed,
customer ratings, and market segments.

**Tools:** Microsoft Excel · PostgreSQL · Power BI

**Project workflow:** Excel (data cleaning) → PostgreSQL (SQL analysis)
→ Power BI (dashboard and reporting)

------------------------------------------------------------------------

## Project overview

The goal of this project is to turn a vehicle dataset into useful
business insights. The analysis compares manufacturers and EV models,
examines relationships between vehicle specifications, and presents the
results in an interactive Power BI dashboard.

  Dataset detail                  Value
  ----------------------------- -------
  Records                         2,000
  Columns                            24
  Brands                             20
  Data period / project label      2026

The dataset includes fields such as brand, model, year, price, battery
capacity, driving range, charging speed, drive type, country of origin,
market segment, annual sales, customer rating, and warranty.

> **Data note:** The figures and findings in this repository describe
> the supplied project dataset. They should not be treated as
> independently verified real-world EV market statistics.

------------------------------------------------------------------------

## Project workflow

### 1. Data cleaning --- Microsoft Excel

The source CSV was reviewed and prepared before analysis. Checks
included:

-   Column names and data structure
-   Missing or blank values
-   Duplicate records
-   Data types and numeric fields
-   Consistency of values used in analysis

The project presentation reports no missing values and no exact
duplicate rows in the supplied dataset.

### 2. Data analysis --- PostgreSQL

The cleaned data was loaded into PostgreSQL. SQL was used to aggregate
sales, rank brands and models, calculate averages, and examine
relationships between numeric fields.

Examples of SQL techniques used:

-   `GROUP BY` and aggregate functions such as `SUM()`, `AVG()` and
    `COUNT()`
-   `ORDER BY` and `LIMIT`
-   Common Table Expressions (CTEs)
-   `DENSE_RANK()` window function
-   `CORR()` for correlation
-   Calculated expressions for range efficiency and a charging
    comparison proxy

### 3. Dashboard --- Power BI

Power BI was connected to the PostgreSQL database to build an
interactive dashboard with KPI cards, charts, and slicers.

Dashboard elements include:

-   Annual sales by brand
-   Battery capacity versus driving range
-   Annual sales by market segment
-   Safety rating by brand
-   Annual sales by brand and country
-   Price-per-mile comparison
-   KPI cards for sales, model count, average price, average range, and
    customer rating
-   Year and brand slicers

The dashboard screenshot in this repository shows the Year slicer set to
**2026**. KPI and chart values therefore reflect the current filter
context shown in that screenshot, not necessarily the unfiltered totals
for the entire CSV.

------------------------------------------------------------------------


## Key Business Questions and Findings

The following business questions were answered using the EV Market 2026 dataset and SQL analysis.

### 1. Which 10 brands have the highest total annual sales?

- Tesla leads with approximately **101.46 million** annual sales units.
- BYD ranks second with **50.47 million**.
- Volkswagen ranks third with **48.19 million**.

### 2. Which brand has the highest average vehicle price?


**Lucid** has the highest average vehicle price of approximately **$192,516.88**.

### 3. Which EV has the longest driving range?



The **Volkswagen ID.4** has the longest driving range at **447 miles**.

### 4. Which EVs offer the best range per kWh?



The **GM/Chevrolet Blazer EV** provides the highest range efficiency at approximately **4.46 miles per kWh**.

### 5. Which market segment has the highest total sales?


The **Premium** market segment leads with approximately **86.51 million** annual sales units.

### 6. Does higher battery capacity generally mean longer driving range?



Yes. The dataset shows a very strong positive correlation of **0.978** between battery capacity and driving range.

### 7. Which country has the most EV model records?



The **United States** has the highest number of EV records, with **774 models**.

### 8. Which model has the highest customer rating?



The **Tesla Model Y** has the highest customer rating of **4.51 out of 5**.

### 9. Which drive type is most common?



**AWD (All-Wheel Drive)** is the most common drive type, appearing in **754 records**.

### 10. Which EVs combine high range and fast charging?



The **Porsche Taycan** achieves the highest score of approximately **1,010.35** using the project's simplified charging comparison metric.

> **Note:** This charging score is a comparison proxy, not a real-world charging-speed prediction.

  -----------------------------------------------------------------------

------------------------------------------------------------------------

## Analysis methodology

### Range efficiency

Range efficiency is calculated as:

``` sql
range_miles::NUMERIC / battery_capacity_kwh
```

The result is expressed as miles per kWh. A higher value means the
vehicle provides more stated driving range per unit of battery capacity
in this dataset.

### Battery capacity and driving range correlation

PostgreSQL's `CORR()` function is used to calculate the Pearson
correlation between battery capacity and driving range:

``` sql
SELECT ROUND(
    CORR(battery_capacity_kwh, range_miles)::NUMERIC,
    3
) AS battery_range_correlation
FROM ev_market_2026
WHERE battery_capacity_kwh IS NOT NULL
  AND range_miles IS NOT NULL;
```

The result, approximately **0.978**, indicates a very strong positive
linear relationship in this dataset. Correlation does not prove that
battery capacity alone causes longer range.

### Charging comparison proxy

The project uses this simplified metric to compare vehicles:

``` sql
(range_miles::NUMERIC / battery_capacity_kwh) * charging_speed_kw
```

This is a **comparison proxy**, not a reliable real-world
miles-added-per-hour measurement. It assumes the rated charging power
can be sustained and does not account for charging curves, temperature,
state of charge, or vehicle charging limits.

------------------------------------------------------------------------

## Repository structure

A suggested GitHub repository structure is:

``` text
EV-Market-Analysis/
│
├── data/
│   └── ev_market_2026.csv
│
├── sql/
│   └── ev_market_2026.sql
│
├── powerbi/
│   └── ev_market_Analysis_Dashboard.pbix
│
├── presentation/
│   └── EV_Market_2026_Updated_Presentation.pptx
│
├── assets/
│   ├── dashboard.webp
│   ├── ev-charging-station.webp
│   └── ev-project-banner.webp
│
└── README.md
```

Update the filenames in the folders to match the names you actually
upload. The image links below assume you place the three supplied images
in `assets/` using the filenames shown above.

------------------------------------------------------------------------

## Dashboard preview

![EV Market Analysis Power BI Dashboard](assets/dashboard.webp)

## EV charging station

![Electric vehicle charging station](assets/ev-charging-station.webp)

## Project banner

![Electric vehicle project banner](assets/ev-project-banner.webp)

------------------------------------------------------------------------

## Files included

-   **CSV dataset:** source data used for the project.
-   **SQL script:** table creation and analysis queries.
-   **Power BI file (.pbix):** interactive dashboard.
-   **PowerPoint (.pptx):** project presentation and findings.
-   **Images:** dashboard screenshot and EV-related visuals.

------------------------------------------------------------------------

## Limitations and considerations

-   This is an analysis of the supplied dataset, not a verified
    market-research report.
-   Dataset values may not represent actual current sales or vehicle
    specifications.
-   Correlation indicates association, not causation.
-   The charging comparison proxy is simplified and should not be
    interpreted as a real charging-performance prediction.
-   Customer ratings should be interpreted with caution because rating
    counts and sampling methodology are not represented in the summary
    findings.

------------------------------------------------------------------------

## Author

**Prashant Kumar**\
B.Tech Student \| Aspiring Data Analyst

This project demonstrates a practical analytics workflow using Excel,
PostgreSQL, and Power BI---from data preparation and SQL querying to
dashboard development and business insight communication.
