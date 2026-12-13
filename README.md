# Airbnb Market Intelligence, Listing Pricing & Guest Experience Analytics Platform

**Programme:** AnalystLab Africa Experience Lab Internship (Week 1)  
**Track:** Track A — Data Analytics  
**Author:** Ranitha CP  

## 1. Project Overview
This project delivers an end-to-end Market Intelligence solution analyzing **279,712 Airbnb listings** and **1,048,575 historical review records** across **10 major global cities**. The objective is to help stakeholders understand listing supply distribution, local-currency pricing patterns, host responsiveness, and seasonal review dynamics through an interactive 4-page Power BI dashboard.

## 2. Tools & Technologies Used
* **Database & Data Processing:** MySQL (`africa` schema) & Python (for initial CSV ingestion — strict No-Excel policy followed).
* **Business Intelligence & Visualization:** Microsoft Power BI Desktop.
* **Documentation:** Markdown & Microsoft Word.

## 3. Repository & Folder Structure
* `RANITHA_africa_dashboard.pbix` — Interactive 4-page Power BI Desktop report https://drive.google.com/file/d/120ZcGDQ0IEtPDg84saPBmDsYmSN8kIg1/view?usp=sharing  
* `sql_validation_queries.sql` — SQL scripts used for data inspection, anomaly detection, and KPI reconciliation.
* `Documentation/`
  * `Data_Quality_Assessment.docx` — Record reconciliation, missing/invalid data handling, and validation evidence.
  * `KPI_and_Business_Analysis.docx` — DAX/KPI definitions and answers to 6 core business questions.
  * `Executive_Summary.docx` — Business problem, 5 key findings, and 3 actionable recommendations.
* `Screenshots/` — High-resolution exports of all 4 dashboard pages and SQL validation outputs.

## 4. Dashboard Architecture (4 Pages)
1. **Market Overview:** Total listings (279.71K), 10 cities, unique hosts (182.02K), and distribution by city, room type, and property type.
2. **Pricing & Property Analysis:** Average vs. median advertised prices within local currencies, plus pricing trends by room type and guest capacity (`accommodates`).
3. **Host Performance Analysis:** Listings per host, superhost share, host response rates, acceptance rates, and response-time breakdown.
4. **Review Activity & Listing Scores:** Historical review volume (1.05M subset), monthly seasonality trends, and aggregate listing review ratings.

## 5. Methodology, Assumptions & Limitations
* **Currency Integrity:** Because `Listings.csv` contains local currencies without an exchange-rate column, prices are strictly analyzed per city and never summed globally.
* **Data Cleaning:** Excluded 114 records with `price <= 0` from price averages and filtered out 4 corrupted `room_type` rows containing numeric values.
* **Review Subset Scope:** The ingested review table reflects a 1,048,575-row extract. Since written review comments are not included in `Reviews.csv`, review volume is interpreted strictly as historical engagement rather than guest sentiment.
* **Advertised Price vs. Revenue:** Listed prices represent asking nightly rates, not actual occupancy or realized host revenue.

## 6. How to Reproduce
1. Load `Listings.csv` and `Reviews.csv` into a MySQL database (`africa` schema).
2. Run the validation scripts in `sql_validation_queries.sql` to verify row counts and data quality metrics.
3. Open `RANITHA_africa_dashboard.pbix` in Power BI Desktop and update the MySQL data source credentials if refreshing data.
