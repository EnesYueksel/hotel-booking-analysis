# 🏨 Hotel Booking Demand Analysis

An end-to-end data analysis project identifying the root causes of booking cancellations (~37%) and providing actionable strategies to secure revenue.

*View the interactive Dashboard [here](https://lookerstudio.google.com/s/kRU8atld5C0)*

---

## 🎯 Business Objective
In the highly competitive hotel industry, booking cancellations are a major challenge. The central business question for this project was:
> "What are the primary drivers of booking cancellations, and what concrete actions can we take to mitigate them?"

## 🛠 Tech Stack
*   **Database:** PostgreSQL
*   **SQL Client:** DBeaver (Data Cleaning & Analysis)
*   **Python:** Pandas, Seaborn, Matplotlib (EDA & Correlation Analysis)
*   **Visualization:** Looker Studio (Interactive Dashboard)

---

## 🔍 Key Findings & Insights

### 1. The "Leaky Bucket" Problem
The City Hotel suffers from a chronic cancellation rate of **~42%**, significantly higher than the Resort Hotel. This is a year-round issue requiring immediate intervention.

### 2. The "Non-Refund Paradox" (Revenue Protection)
A deep-dive SQL analysis revealed a counter-intuitive insight:
*   **Non-Refundable bookings** show a cancellation rate of **99%**.
*   **Interpretation:** These are predominantly "No-Shows". Since the deposit is non-refundable, this actually represents **100% secured revenue**, making it a powerful tool for risk management.

### 3. Engagement Reduces Risk
Guests who make at least one special request are **50% less likely to cancel**. Customer engagement acts as a strong commitment signal.

---

## 📈 Dashboard & Recommendations

Based on the analysis, I proposed two strategic actions:
1.  **Expand Non-Refundable Rates:** Aggressively market non-refundable rates for high-risk bookings (Lead Time > 120 days) to convert potential cancellations into secured revenue.
2.  **Automated Engagement:** Implement post-booking emails to encourage special requests, thereby shifting guests from "low commitment" to "high commitment".

---

## 📂 Project Structure

*   `sql/`: Contains raw SQL queries for data cleaning and KPI calculation.
*   `python/`: Python scripts used for Exploratory Data Analysis (EDA) and correlation heatmaps.
*   `assets/`: Screenshots and supplementary images.

---


*Data Source: [Hotel Booking Demand on Kaggle](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand*
