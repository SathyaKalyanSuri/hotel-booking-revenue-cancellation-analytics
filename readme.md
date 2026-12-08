# Hotel Booking Revenue & Cancellation Analytics

An end-to-end analytics project examining **85,586 cleaned hotel booking records** (from 119,390 raw records) across City and Resort hotels to identify reservation patterns, cancellation drivers, and revenue leakage using **Python, SQL, Power BI, and Excel**.



## Business Problem
High booking cancellation rates create significant room-inventory uncertainty and revenue leakage. Raw reservation logs alone do not show hotel management *which booking channels, lead-time windows, seasons, deposit policies, or customer segments* drive the majority of lost revenue.

## Tech Stack & Workflow
- **Python (Pandas, NumPy):** Audited data quality, handled missing values (`children`, `country`, `agent`, `company`), removed `31,994` exact duplicates and invalid records (`0` guests, `adr <= 0`, `total_nights <= 0`), and engineered 6 business features (`total_nights`, `booking_window`, `seasonality`, `potential_revenue`, `actual_revenue`, `lost_revenue`) plus `arrival_date`.
- **SQL (SQLite / MySQL-compatible ANSI SQL):** Executed 7 structured business queries covering overall KPIs, seasonal hotel patterns, lead-time and deposit cancellation drivers, booking channel performance, customer segmentation, and top-5 revenue-loss markets using a CTE and `DENSE_RANK()`.
- **Power BI (DAX & Star Schema):** Built a `Dim_Date` Star Schema (`1:*` single-direction relationship) and 7 core DAX measures (`Total Bookings`, `Cancelled Bookings`, `Cancellation Rate %`, `Potential Revenue`, `Actual Revenue`, `Lost Revenue`, `Avg ADR`) powering an interactive executive dashboard.
- **Excel / WPS Spreadsheets (MIS Reporting):** Built a stakeholder-ready `MIS_Report` sheet with a multi-level PivotTable (`hotel` × `market_segment`) and `COUNTIF`/`SUMIF` executive KPI summary.

## Key Metrics (Cleaned Dataset: 85,586 Valid Bookings)
| Metric | Value |
| :--- | ---: |
| Raw Records Loaded | 119,390 |
| Clean Valid Bookings | 85,586 |
| Cancelled Bookings | 23,840 |
| Overall Cancellation Rate | 27.86% |
| Potential Revenue | 34,451,654.93 |
| Actual Realized Revenue | 22,967,611.95 |
| Lost Revenue (Leakage) | 11,484,042.98 (33.3%) |

## Key Findings
1. **Online TA Drives ~81% of Revenue Leakage:** `Online TA` (`TA/TO`) generated `50,952` bookings with a `35.68%` cancellation rate and **9.28M in lost revenue**, compared to `Direct` bookings (`15.04%` cancel rate, `924K` lost) and `Offline TA/TO` (`14.95%` cancel rate, `817K` lost).
2. **Long Lead Times Cancel at 4.4× the Rate of Last-Minute Bookings:** `Long (90d+)` bookings cancelled at **37.02%** (`6.02M` lost—over half of all revenue loss), while `Last Minute (0–7d)` bookings cancelled at just **8.43%** (`385K` lost).
3. **Repeat Guests Are Far More Reliable:** First-time `Transient` guests (`68,135` bookings) cancelled at **31.33%** (`10.68M` lost), whereas repeat `Transient` guests (`2,475` bookings) cancelled at only **7.68%** (`44K` lost).
4. **Distinct Seasonal Risk by Hotel Type:** `City Hotel` maintained elevated cancellation rates year-round (`28.64%`–`32.29%`), whereas `Resort Hotel` experienced concentrated peak-season risk (`Peak` ADR `160.25`, `31.35%` cancel rate, `3.38M` lost vs. `16.97%` in `Off-Peak`).
5. **Geographic Concentration of Leakage:** Using `DENSE_RANK()` in SQL, the top 5 markets by lost revenue were **PRT** (`4.23M`, `36.99%` cancel rate), **GBR** (`996K`), **ESP** (`954K`), **FRA** (`861K`), and **DEU** (`490K`).

## Business Recommendations
- **Tighten Cancellation & Deposit Rules on Long-Window OTA Bookings:** Introduce partial deposits or stricter free-cancellation cutoffs for `Online TA` bookings made `90+` days in advance, where over half of revenue leakage is concentrated.
- **Shift Demand Toward Direct & Repeat Channels:** Incentivize `Direct` bookings (loyalty perks, flexible check-in, member rates) to reduce reliance on high-cancellation OTAs (`35.68%` vs. `15.04%` direct).
- **Peak-Season Overbooking & Re-Confirmation Controls:** Implement automated pre-arrival re-confirmation reminders for `Peak` Resort bookings and `Transient` first-time guests to recover inventory before check-in.

## Repository Structure
```text
hotel-booking-revenue-cancellation-analytics/
├── Hotel_Booking_Analytics.ipynb   # Data cleaning & feature engineering in Python (Pandas, NumPy)
├── hotel_analysis.sql              # Standalone SQL business analysis queries (ANSI / MySQL 8.0+)
├── hotel_booking_dashboard.pbix    # Interactive Power BI report with Star Schema & DAX measures
├── dashboard_overview.png          # Executive dashboard screenshot
├── hotel_MIS.xlsx                  # Excel MIS PivotTable & SUMIF/COUNTIF summary report
└── README.md                       # Project documentation and findings
```

## Data Source & Limitations
- **Source:** Public Hotel Booking Demand dataset (`hotel_bookings.csv`, 2015–2017 City & Resort hotel bookings). Raw/cleaned CSV files are excluded from the repository to keep it lightweight and can be reproduced by running `Hotel_Booking_Analytics.ipynb`.
- **Limitations:** `adr` represents average daily room rate only (excluding ancillary F&B/spa spend), and `Non Refund` deposit bookings (`1,038` rows, `94.70%` recorded cancellation) reflect a known dataset anomaly where historical cancellations/no-shows were tagged as non-refundable.