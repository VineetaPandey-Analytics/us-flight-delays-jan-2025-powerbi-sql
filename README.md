# US Flight Delays & Performance Analysis (Jan 2025)

A 3-page **Power BI** dashboard paired with a **PostgreSQL** Exploratory Data Analysis (EDA) script analyzing **539,747 flight records** from **January 2025** (BTS On-Time Performance dataset).

---

## Project Overview
This project explores US domestic flight operations for January 2025 to understand overall airline reliability, delay patterns, cancellation causes, diversions, and the busiest/most disrupted routes.

- **Dataset:** [US Flight Delays 2025 (BTS On-Time Performance) — Kaggle](https://www.kaggle.com/datasets/a7madmostafa/us-flight-delays-2025-bts-on-time-performance)
- **Time Period:** January 2025 only
- **Total Records:** 539,747 flights
- **Tools Used:** PostgreSQL (pgAdmin), Microsoft Power BI Desktop, DAX, Power Query
- **Analysis Type:** Descriptive & Diagnostic Analysis

## Key Business Questions Answered
1. **Day-of-Week Pressure:** Which days of the week carry the heaviest flight volume and highest delay or diversion pressure across the network?
2. **Route Bottlenecks & Hotspots:** Which specific routes drive the biggest bottlenecks in traffic, cancellations, and arrival delays, and how do those hotspots shift across airlines and days?
3. **Airline Reliability & Root Causes:** Which airlines have the weakest reliability and cancellation rates, and which underlying delay causes—Carrier, Weather, NAS, or Security—are driving their disruptions?

---

## Repository Contents
| File | Description |
| :--- | :--- |
| `US_Flight_Performance_2025.pbix` | Interactive 3-page Power BI dashboard |
| `usflights_2025_dashboard_report.pdf` | Exported PDF version of the 3-page dashboard |
| `US Flight Project Walkthrough.pdf` | 9-slide project overview, insights, and future scope deck |
| `README.md` | Project overview, business questions, and analysis notes |
| `usflights_2025_EDA.sql` | PostgreSQL script for data checks, delay/cancellation analysis, and validation queries |

---

## Data & SQL Notes
- All analysis and metrics reflect **January 2025** data only (539,747 records).
- In the SQL script (`usflights_2025_EDA.sql`), `ELSE 'NOT CANCELLED'` is intentionally retained in Query 2 to stay consistent with the Power BI dashboard logic, where visual-level filters handle non-cancelled records.

---

## Dashboard Preview

- **Page 1: Executive Overview**
  <img width="1330" height="737" alt="Executive Overview" src="https://github.com/user-attachments/assets/01343d20-ea33-4b79-872f-89250e6e5afc" />
- **Page 2: Delay & Cancellation Analysis**
  <img width="1315" height="745" alt="Delay & Cancellation Analysis" src="https://github.com/user-attachments/assets/6d46c611-8ec6-4764-9fac-f64e3e7efee8" />

- **Page 3: Airline & Route Performance**
  <img width="1326" height="755" alt="Airline & Route Performance" src="https://github.com/user-attachments/assets/12b3338f-4f01-45fc-bf51-331f1b5e28e6" />
  
---

## Key Insights (Jan 2025)
- **Overall Reliability:** Out of **539,747** total flights, overall cancellations remained low at **3.02%**, indicating strong baseline operational resilience. However, among active flights, **18.79%** experienced arrival delays of **15+ minutes**, with delay pressure peaking on **Sundays and Mondays**.
- **Day-of-Week Diversion Spike:** Flight **diversions peaked specifically on Thursdays**, standing out from other days of the week.
- **Primary Cancellation Driver:** **Weather disruptions** accounted for the highest share of flight cancellations in January 2025.

- **Airport & Route Bottlenecks:**
  - **DEN, PHX, SFO, LAX, LGA, and ORD** emerged as the busiest airports in the network.
  - **ORD–LGA** (and its return leg) carried heavy traffic and recorded both the **highest delays** and major cancellation volume, while **DCA–ATL** ranked at the top for cancellations.
  
- **Airline Reliability Contrast:**
  - **Best Performers (WN, AA):** Handled high flight volumes while keeping cancellation rates **under 4%**.
  - **Weakest Performer (OH):** Operated lower flight volume yet experienced elevated disruptions, with a **~9% cancellation rate** and higher delays.
- **Airline Delay Root Causes:** **Carrier Delay** was the dominant delay factor across all top 5 airlines (**53%–62%**). Individually, **United Airlines (UA)** faced the highest **NAS delay share (40.1%)**, while **SkyWest (OO)** experienced the highest **Weather delay impact (20.6%)**.

## Future Scope
- Expand the analysis to full-year 2025 data to identify seasonal delay and weather patterns.
- Incorporate operational factors (such as aircraft turnaround time or hub congestion) to build prescriptive recommendations.

## Author
**Vineeta Pandey**  
- **GitHub:** [VineetaPandey-Analytics](https://github.com/VineetaPandey-Analytics)
- **LinkedIn:** [Vineeta Pandey](https://www.linkedin.com/in/vineeta-pandey-6a5b58283)
