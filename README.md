# Airbnb Data Analytics Project

## Project Overview

This project analyses Airbnb listing, host and review data to explore
marketplace composition, property characteristics, host-related
indicators and historical review activity. The analysis was completed as
part of the Analyst Lab Africa Data Analytics internship track.

Microsoft SQL Server was used for data inspection, data-quality
assessment and analytical queries. Microsoft Power BI was used to build
an interactive, four-page dashboard.

## Project Objectives

-   Assess the structure and quality of the supplied Airbnb datasets.
-   Explore listing distribution across cities, room types and property
    types.
-   Examine listing prices and property characteristics.
-   Analyse host indicators, including superhost status, response
    information and identity verification.
-   Explore review activity over time and available listing rating
    information.
-   Communicate the results through an interactive Power BI dashboard
    and supporting documentation.

## Tools Used

-   **Microsoft SQL Server / SSMS** --- data import, validation,
    cleaning checks and SQL analysis.
-   **Microsoft Power BI** --- data modelling, measures, interactive
    visuals and dashboard development.
-   **Microsoft Excel** --- supporting KPI documentation and data
    review.
-   **Microsoft Word** --- project reports and documentation.

## Datasets

The project used two main datasets:

1.  **Listings dataset** --- 279,712 listing records, containing
    listing, property, location, price and host-related attributes.
2.  **Reviews dataset** --- 5,373,143 review records, containing review
    identifiers, listing identifiers, dates and reviewer identifiers.

The listings dataset covers 10 cities: Bangkok, Cape Town, Hong Kong,
Istanbul, Mexico City, New York, Paris, Rio de Janeiro, Rome and Sydney.

## Analysis Workflow

1.  Imported the datasets into Microsoft SQL Server.
2.  Verified record counts, columns and data types.
3.  Assessed missing values and duplicate identifiers.
4.  Examined listing, property, host and review characteristics using
    SQL queries.
5.  Prepared measures and calculated fields for dashboard reporting.
6.  Built and reviewed the four-page Power BI dashboard.
7.  Checked selected KPI totals against SQL results and tested selected
    page filters.
8.  Prepared findings, recommendations and project documentation.

## Key Findings

-   The listings dataset contains **279,712 listings** across **10
    cities** and **182,024 distinct hosts**.
-   Entire-place listings represent approximately **65.07%** of the
    room-type mix; private rooms represent approximately **31.10%**.
-   Entire apartments are the largest property category, with **138,989
    listings** (approximately **49.69%**).
-   The dashboard's average listings-per-host measure is approximately
    **1.86**.
-   Rating values are available for **188,307 listings**. The average
    rating among listings with an available rating is approximately
    **93.41** on the dataset's 0--100 scale.
-   The reviews dataset contains **5,373,143 review records**. The
    highest annual review volume in the supplied history occurred in
    **2019**, with **1,633,546 records**.
-   Data completeness varies across fields. For example, district is
    missing for **242,700 listings**, and acceptance rate is missing for
    **113,087 listings**.

## Power BI Dashboard

The dashboard contains four pages:

1.  **Airbnb Market Overview** --- listing totals, city coverage,
    room-type mix and property-type mix.
2.  **Pricing and Property Analysis** --- listing price views by city,
    room type, accommodation capacity and property type.
3.  **Host Performance Analysis** --- host totals, average listings per
    host, superhost status, response-time information, acceptance-rate
    information and identity verification.
4.  **Review Activity and Listing Scores** --- review totals, review
    activity over time and available listing rating information.

## Recommendations

1.  **Improve listing data completeness.** Encourage completion of
    important listing attributes, particularly district and other fields
    with substantial missingness.
2.  **Improve host-indicator data quality.** Monitor response time,
    response rate and acceptance rate separately, and improve the
    completeness and consistency of these fields before making strong
    performance comparisons.
3.  **Use review trends for service-quality monitoring.** Track review
    activity and available scores, while clearly distinguishing
    historical trends from current marketplace performance.

## Data Quality and Interpretation Notes

-   The reviews dataset contains **5,373,143 records** and **5,372,983
    distinct review IDs**. These are different measures and should not
    be used interchangeably.
-   The latest review date in the supplied dataset is **1 March 2021**.
    Review trends therefore describe the historical period available in
    the data, not current activity.
-   The average rating of approximately 93.41 is based only on listings
    with a recorded rating.
-   The source listings data did not contain a confirmed currency field.
    Currency labels used in the dashboard were derived from
    city-to-currency mappings. These mappings should be independently
    verified before drawing conclusions from cross-city price
    comparisons.
-   Some host and listing attributes contain substantial missing values.
    Findings based on those fields may represent only the records where
    the relevant information is available.
-   The average listings-per-host value is an arithmetic average, not
    the median.

## Validation

The following dashboard totals were checked against the SQL analysis:

  KPI                      Checked value
  ---------------------- ---------------
  Total listings                 279,712
  Total hosts                    182,024
  Total review records         5,373,143

Selected filters were also tested: the city filter on the market
overview page, room-type filter on the pricing page, superhost filter on
the host page and city filter on the review page. The relevant dashboard
content responded to these selections.

These checks cover the specific KPI totals and filter interactions
listed above; they do not represent exhaustive testing of every visual
or filter combination.

## Repository Contents

Suggested repository organisation:

``` text
Airbnb-Data-Analytics/
├── README.md
├── SQL/
│   └── [AirBnb Market Analysis.sql]
├── Dashboard/
│   └── [AirBnb Market Dashboard.pbix]
├── Dashboard-Screenshots/
│   ├── 01_Airbnb_Market_Overview.png
│   ├── 02_Pricing_Property_Analysis.png
│   ├── 03_Host_Performance.png
│   └── 04_Review_Activity.png
├── Reports/
│   ├── [Airbnb_Data_Quality_Assessment.docx]
│   ├── [AIRBNB MARKET SQL, EDA AND BUSINESS FINDINGS.docx]
│   └── [Airbnb_Dashboard_Validation_Evidence.docx]
└── Documentation/
    └── [Airbnb_KPI_Definition_Sheet.xlsx]
```

## Power BI Dashboard

The interactive Power BI dashboard for this project can be accessed below:

[View / Download Airbnb Power BI Dashboard](https://drive.google.com/file/d/1YXUsNV_xSfOjBQbrr4lIRbiK8OK2idq0/view?usp=sharing)

Hosted on Google Drive.

## Conclusion

This project demonstrates the use of SQL for data-quality assessment and
exploratory analysis, and Power BI for communicating findings through
interactive dashboards. It highlights marketplace composition, host
indicators, review history and data-quality limitations, while providing
practical recommendations for improving data completeness and analytical
reliability.
