# Food Delivery Analytics

## 1. Project Overview

**Food Delivery Analytics** is an end-to-end data analytics portfolio project that investigates the operational, environmental, and route-related factors associated with longer food delivery times. Using a dataset of **50,000 food delivery orders** spanning **January 1, 2025 to December 31, 2025**, the project combines **Python** (data cleaning and exploratory data analysis), **MySQL** (structured querying and KPI aggregation), and **Power BI** (interactive dashboarding).

> **Scope Note:** This project analyzes actual delivery duration (`Time_taken_min`) and the factors associated with longer delivery times. The dataset does **not** contain promised-delivery ETAs, SLA breach flags, or order cancellation records; therefore, all findings describe observed delivery durations and statistical associations rather than promised-time delays, cancellations, or causal claims.

---

## 2. Business Problem / Problem Statement

Food delivery platforms and restaurant partners rely on consistent, predictable delivery times to maintain customer satisfaction and operational efficiency. However, total delivery duration varies widely—ranging from **10 minutes to 180 minutes** in this dataset (mean: **83.87 minutes**, median: **78.00 minutes**).

To improve operational planning, dispatching, and customer expectation management, stakeholders need to understand:
- Which operational and environmental conditions are most strongly associated with longer delivery times?
- How do traffic congestion, weather, vehicle type, restaurant load, distance, and time of day relate to delivery duration?
- Where do extreme delivery times (statistical outliers) occur most frequently?

---

## 3. Project Objectives

1. **Audit and Clean the Dataset:** Validate data types, check for missing values, duplicates, and logical anomalies, and standardize date formatting for downstream SQL and BI tools.
2. **Perform Exploratory Data Analysis (EDA):** Examine distributions, quantiles, IQR-based outliers, correlations, and bivariate relationships in Python.
3. **Conduct Structured SQL Analysis:** Load the cleaned dataset into MySQL to compute order volumes, average delivery times, speed metrics, preparation vs. post-preparation time, monthly trends, and multi-factor breakdowns.
4. **Build an Interactive Power BI Dashboard:** Present key metrics and slicers in `report.pbix` for interactive exploration by stakeholders.
5. **Derive Actionable Insights:** Translate observed patterns into clear, data-backed observations while distinguishing correlation/association from causation.

---

## 4. Dataset Description

The `dataset/` directory contains both the original raw file (`Food_delivery.csv`) and the cleaned output (`food_delivery_cleaned.csv`).

- **Records:** 50,000 orders (`ORD000001` to `ORD050000`)
- **Columns:** 15 features
- **Date Range:** `2025-01-01` to `2025-12-31`
- **Data Quality:** 0 missing values, 0 duplicate rows, and 0 duplicate `Order_ID` values. (In `food_delivery_cleaned.csv`, `Order_Date` is standardized from `DD-MM-YYYY` to `YYYY-MM-DD`.)

| Column | Data Type | Description |
| :--- | :--- | :--- |
| `Order_ID` | String | Unique identifier for each order (`ORD000001`–`ORD050000`) |
| `Order_Date` | Date | Date the order was placed (`2025-01-01` to `2025-12-31`) |
| `Order_Hour` | Integer | Hour of the day the order was placed (`0`–`23`) |
| `Day_of_Week` | String | Day name (`Monday`–`Sunday`), verified against `Order_Date` |
| `Is_Weekend` | Integer | Binary indicator (`0` = Weekday, `1` = Weekend) |
| `Weather` | String | Weather condition (`Clear`, `Cloudy`, `Rain`, `Fog`, `Storm`) |
| `Vehicle_Type` | String | Delivery vehicle (`Bike`, `Scooter`, `Electric Scooter`, `Bicycle`) |
| `Restaurant_Load` | String | Kitchen workload level (`Low`, `Medium`, `High`) |
| `Preparation_Time_Min` | Integer | Food preparation time in minutes (`5`–`51`, mean: `24.03`) |
| `Road_Distance_km` | Float | Road distance in kilometers (`0.08`–`70.82`, mean: `26.20`) |
| `Delivery_Distance_Category` | String | Distance tier (`Short`, `Medium`, `Long`) |
| `Traffic_Level` | String | Traffic congestion level (`Low`, `Moderate`, `High`, `Severe`) |
| `Number_of_Signals` | Integer | Traffic signals along the route (`2`–`18`, mean: `9.73`) |
| `Average_Speed_kmph` | Float | Average travel speed in km/h (`8.0`–`48.3`, mean: `31.76`) |
| `Time_taken_min` | Integer | Total delivery time in minutes (`10`–`180`, mean: `83.87`) |

---

## 5. Tools and Technologies Used

- **Python:** Core data processing and analysis environment
- **Pandas & NumPy:** Data loading, validation, date parsing, grouping, and quantile/IQR calculations
- **Matplotlib & Seaborn:** Distribution plots, correlation heatmaps, scatter plots, line plots, and box plots
- **MySQL:** Relational storage (`food_delivery_analysis.food_delivery`) and SQL-based KPI, trend, and multi-dimensional queries
- **Power BI:** Interactive visual reporting (`report.pbix`)

---

## 6. Project Workflow

1. **Data Understanding (`notebook/eda.ipynb`):**
   - Inspected dataset shape (`50,000 × 15`), column types, summary statistics, and categorical value counts.
   - Verified `Day_of_Week` consistency against `Order_Date` for all 50,000 records.
2. **Data Cleaning and Processing (`notebook/eda.ipynb`):**
   - Confirmed zero missing values, zero duplicate rows, zero invalid `Order_Hour` or `Is_Weekend` values, and no non-positive numeric measurements.
   - Checked trailing whitespace across categorical columns (`True` for all).
   - Identified 1 record (`ORD002738`) where `Time_taken_min` (`21` min) was slightly lower than `Preparation_Time_Min` (`23` min) and retained it after inspection.
   - Converted `Order_Date` to datetime (`YYYY-MM-DD`) and exported `food_delivery_cleaned.csv`.
3. **Exploratory Data Analysis (`notebook/eda.ipynb`):**
   - Analyzed `Time_taken_min` quantiles (25th: `58`, 50th: `78`, 75th: `102`, 90th: `133`, 95th: `162`, 99th: `180` minutes).
   - Flagged **2,153 potential upper outliers** (`4.31%` of orders) above the IQR upper fence of **168.0 minutes** (`169`–`180` min, mean `178.53` min).
   - Computed Pearson correlations and generated visualizations (histograms, heatmaps, box plots, scatter plots, and hourly/daily trend charts).
4. **SQL Analysis (`sql/Food_delivery.sql`):**
   - Imported `food_delivery_cleaned.csv` into MySQL and ran 30+ analytical queries covering data quality checks, descriptive KPIs, category breakdowns, speed by traffic level, post-preparation time, monthly trends, and an analytical `Time_taken_min > 45` minutes threshold.
5. **Power BI Dashboard (`report.pbix`):**
   - Built an interactive Power BI report connected to the cleaned dataset to explore delivery performance across time, weather, traffic, vehicle type, and restaurant load.

---

## 7. Key Analysis Areas

- **Traffic Level:** Delivery duration and average speed across `Low`, `Moderate`, `High`, and `Severe` traffic.
- **Weather Conditions:** Delivery duration across `Clear`, `Cloudy`, `Rain`, `Fog`, and `Storm`.
- **Restaurant Load:** Impact of `Low`, `Medium`, and `High` kitchen load on `Preparation_Time_Min` and total `Time_taken_min`.
- **Vehicle Type:** Delivery duration differences across `Bike`, `Scooter`, `Electric Scooter`, and `Bicycle`.
- **Weekday vs. Weekend:** Comparison of order volume, preparation time, and delivery time between weekdays (`Is_Weekend = 0`) and weekends (`Is_Weekend = 1`).
- **Preparation Time:** Relationship between kitchen preparation time and total delivery time, as well as post-preparation transit time.
- **Road Distance:** Correlation between `Road_Distance_km` and `Time_taken_min`, plus breakdown by `Delivery_Distance_Category`.
- **Average Speed:** Inverse relationship between `Average_Speed_kmph` and `Time_taken_min`, and how speed drops under heavier traffic.

---

## 8. Key Findings and Business Insights

> **Correlation vs. Causation:** The metrics below reflect observed statistical associations and group averages in the 2025 dataset; they do not establish direct causal effects, as multiple factors (such as distance, vehicle type, traffic, and weather) can co-occur.

### Overall Delivery Time Distribution
- Across **50,000 orders**, total delivery time averages **83.87 minutes** (median: **78.00 minutes**, std: **35.43 minutes**, range: **10–180 minutes**).
- Using the SQL script's analytical categorization (`< 30` min Fast, `30–45` min Moderate, `> 45` min Slow): **807 orders** are `< 30` min, **4,670** are `30–45` min, and **44,523 (`89.05%`)** exceed `45` minutes—largely because **94.48% (`47,238`)** of orders fall in the `Long` distance category (overall mean distance: **26.20 km**).

### Numeric Correlations with `Time_taken_min`
- **Road Distance (`Road_Distance_km`):** Strong positive correlation (**r = 0.70**). Longer distances are strongly associated with longer delivery times (`Long`: **86.50 min**, `Medium`: **40.17 min**, `Short`: **33.68 min**).
- **Average Speed (`Average_Speed_kmph`):** Moderate-to-strong negative correlation (**r = -0.60**). Lower speeds are associated with substantially longer delivery times.
- **Preparation Time (`Preparation_Time_Min`):** Weak-to-moderate positive correlation (**r = 0.23**).
- **Number of Signals (`Number_of_Signals`):** Weak positive correlation (**r = 0.13**).
- **Weekend Indicator (`Is_Weekend`):** Weak positive correlation (**r = 0.10**).
- **Order Hour (`Order_Hour`):** Very weak linear correlation (**r = 0.03**), though hourly averages peak around morning/evening windows (e.g., **10:00** at **89.32 min**, **18:00** at **88.21 min**, **19:00** at **87.83 min** with the highest order volume of **4,773 orders**).

### Breakdown by Operational & Environmental Factors

| Dimension | Category | Orders | Avg Delivery Time (min) | Orders > 45 min (%) |
| :--- | :--- | ---: | ---: | ---: |
| **Traffic Level** | Severe | 524 | 134.40 | 99.24% |
| | High | 3,744 | 111.73 | 96.98% |
| | Moderate | 13,165 | 92.30 | 93.38% |
| | Low | 32,567 | 76.44 | 86.22% |
| **Weather** | Storm | 2,437 | 114.45 | 97.09% |
| | Rain | 9,073 | 98.86 | 94.28% |
| | Fog | 3,413 | 84.15 | 89.66% |
| | Cloudy | 11,085 | 79.02 | 87.76% |
| | Clear | 23,992 | 77.30 | 86.76% |
| **Vehicle Type** | Bicycle | 5,310 | 130.40 | 97.48% |
| | Electric Scooter | 8,852 | 89.05 | 92.32% |
| | Scooter | 12,895 | 82.36 | 89.91% |
| | Bike | 22,943 | 71.95 | 85.35% |
| **Restaurant Load** | High | 15,799 | 86.07 | 90.79% |
| | Medium | 16,450 | 83.60 | 88.66% |
| | Low | 17,751 | 82.16 | 87.85% |
| **Day Type** | Weekend (`Is_Weekend = 1`) | 14,180 | 89.62 | 90.65% |
| | Weekday (`Is_Weekend = 0`) | 35,820 | 81.59 | 88.41% |

### Additional Analytical Insights
- **Traffic & Speed Relationship:** Average speed drops steadily as traffic worsens—from **35.22 km/h** (`Low` traffic) to **27.13 km/h** (`Moderate`), **20.34 km/h** (`High`), and **14.47 km/h** (`Severe`).
- **Restaurant Load vs. Post-Preparation Time:** Average preparation time rises from **22.26 min** (`Low` load) to **23.49 min** (`Medium`) and **26.59 min** (`High`), while average post-preparation transit time remains nearly constant (~**59.49–60.11 min**). This indicates that the higher total delivery time under `High` restaurant load is primarily associated with longer kitchen preparation rather than slower transit.
- **Weekday vs. Weekend:** Average preparation time is virtually identical on weekdays (**24.03 min**) and weekends (**24.04 min**), whereas total delivery time is **~8 minutes longer on weekends** (**89.62 min** vs. **81.59 min**), alongside a negative correlation between `Is_Weekend` and `Average_Speed_kmph` (**r = -0.19**).

---

## 9. Dashboard Preview

The interactive Power BI dashboard is stored in [`report.pbix`](report.pbix).

To view the interactive visuals, filters, and KPI cards:
1. Download or clone this repository.
2. Open [`report.pbix`](report.pbix) in **Power BI Desktop** (Windows).

![Food Delivery Analytics Dashboard](images/dashboard.png)


## 10. Repository Structure

```text
Food-Delivery-Analytics/
├── dataset/
│   ├── Food_delivery.csv            # Original raw dataset (50,000 rows, 15 columns)
│   └── food_delivery_cleaned.csv    # Cleaned dataset with standardized Order_Date
├── images/
│   └── dashboard.png                # Power BI dashboard screenshot
├── notebook/
│   └── eda.ipynb                    # Python data cleaning & exploratory data analysis
├── sql/
│   └── Food_delivery.sql            # MySQL data import & analytical SQL queries
├── report.pbix                      # Interactive Power BI Desktop dashboard
├── .gitignore                       # Git exclusions (.venv, cache, checkpoints, .env)
└── README.md                        # Project documentation
```

---

## 11. How to Run the Project

### Prerequisites
- **Python 3.10+** with `pandas`, `numpy`, `matplotlib`, `seaborn`, and `jupyter`
- **MySQL Server & MySQL Workbench** (or MySQL CLI)
- **Power BI Desktop** (for opening `.pbix` files)

### 1. Run the Python Notebook
1. Create and activate a virtual environment (optional):
   ```bash
   python -m venv .venv
   # Windows PowerShell:
   .venv\Scripts\Activate.ps1
   ```
2. Install dependencies:
   ```bash
   pip install pandas numpy matplotlib seaborn jupyter
   ```
3. Launch Jupyter and open `notebook/eda.ipynb`:
   ```bash
   jupyter notebook notebook/eda.ipynb
   ```
   *(Note: Update the CSV path in Cell 1 to `../dataset/Food_delivery.csv` if running from inside `notebook/`.)*

### 2. Run the MySQL Analysis
1. Create the database `food_delivery_analysis` and table `food_delivery` matching the 15 columns of `food_delivery_cleaned.csv`.
2. Update the file path in the `LOAD DATA LOCAL INFILE` statement in `sql/Food_delivery.sql` to match your local path to `dataset/food_delivery_cleaned.csv`.
3. Execute `sql/Food_delivery.sql` in MySQL Workbench or the MySQL client.

### 3. Open the Power BI Report
1. Open **Power BI Desktop**.
2. Go to **File → Open** and select `report.pbix`.
3. If prompted to refresh data sources, update the local path to `dataset/food_delivery_cleaned.csv`.

---

## 12. Conclusion

This project demonstrates an end-to-end analytics workflow—from raw data validation and exploratory analysis in **Python**, through structured KPI querying in **MySQL**, to interactive reporting in **Power BI**. Across 50,000 deliveries in 2025, **road distance**, **average travel speed**, **traffic severity**, **adverse weather (storm/rain)**, and **vehicle type** show the strongest associations with total delivery duration, while **high restaurant load** primarily adds time during kitchen preparation. Together, these findings provide a clear foundation for operational monitoring and capacity planning.

---

## 13. Author

**Rutuja Patil**
