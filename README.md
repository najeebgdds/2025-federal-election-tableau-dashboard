
# 2025-federal-election-tableau-dashboard
An interactive Tableau dashboard analyzing the 2025 Australian Federal Election using SQL-cleaned data. The project highlights total seats, seat share, dominant party by state, and party seat changes from the previous election.
# 🇦🇺 2025 Australian Federal Election Dashboard
## Live Dashboard
View the interactive Tableau dashboard here:
https://public.tableau.com/app/profile/najeeb.ullah1185/viz/AECDashboard_17769523202010/2025AustralianFederalElectionResultsOverview?publish=yes


##  Project Overview

This project analyzes the **2025 Australian Federal Election results** using SQL and Tableau.
It provides insights into party performance, seat distribution, and electoral dominance across states.

The goal of this project is to demonstrate **data cleaning, SQL analysis, and dashboard storytelling**.

---

##  Tools & Technologies

* SQL (SQLite / PostgreSQL concepts)
* Tableau Public
* DBeaver
* CSV Data (Australian Electoral Commission)

---

##  Dataset

Data sourced from the Australian Electoral Commission (AEC):

* House Members Elected
* Party Representation Summary

---

##  Data Preparation

* Cleaned raw CSV files (removed metadata/header issues)
* Standardized column names
* Created structured tables:

  * `election_results`
  * `party_summary_clean`
  * Built derived dataset:

  * `dominant_party_state`

---

##  Data Model

* **election_results** → division-level winners
* **party_summary_clean** → aggregated party results
* **dominant_party_state** → leading party per state

---

##  Key Insights

* Australian Labor Party secured **94 out of 150 seats**
* Majority government achieved (threshold: 76 seats)
* Labor dominated most states
* Liberal National Party led only in Queensland
* Significant seat gain for Labor compared to previous election

---

##  Dashboard Features

* KPI indicators (Total Seats, Leading Party, Government Status)
* Seats by Party distribution
* Seat Share percentage analysis
* Dominant Party by State (map visualization)
* Seat Change comparison vs last election

---

##  SQL Analysis

Includes queries for:

* Party seat counts
* State-wise performance
* Seat change calculations
* Window functions (RANK, PARTITION BY)

---

##  Dashboard Preview

![Dashboard](Tableau/aec_dashboard.png)

---

##  How to Use

1. Load CSV files into database (SQLite/PostgreSQL)
2. Run SQL scripts in `/sql`
3. Connect Tableau to cleaned data
4. Recreate dashboard using provided structure

---

##  Skills Demonstrated

* Data Cleaning & Transformation
* SQL Querying & Joins
* Data Modeling
* Data Visualization (Tableau)
* Analytical Thinking & Storytelling

---

##  Author

Najeeb Ullah
