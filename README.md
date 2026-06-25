# 🏭 Axon Manufacturing Analytics

![Excel](https://img.shields.io/badge/Microsoft_Excel-Advanced-217346?logo=microsoft-excel&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-Desktop-F2C811?logo=powerbi&logoColor=black)
![Tableau](https://img.shields.io/badge/Tableau-Public-E97627?logo=tableau&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?logo=mysql&logoColor=white)
![Records](https://img.shields.io/badge/Production_Records-10.6K+-yellow)

> An end-to-end manufacturing analytics project — from raw production data to interactive dashboards — built using **Excel**, **Power BI**, **Tableau** and **SQL**.

---

## 📌 Project Overview

**Axon Inc.** is a garment manufacturing company producing for global buyers such as H&M, Nike, Uniqlo and Zara. With production spread across multiple departments, machines and operations, the business needed a reliable way to track how much was being made, how much was being rejected, and where the biggest quality losses were happening.

### The Problem

Axon relied on **manual, Excel-only reporting**, which led to errors and delivery delays. There was **no real-time visibility** into production, rejection or wastage metrics, and data was **disconnected** across machines, departments and buyers. KPI definitions were inconsistent between teams, and resource/quality tracking was difficult — leading to slow, reactive decision-making.

### The Solution

A full analytics pipeline was built to:

- Integrate shop-floor production data into a single, normalized SQL database
- Define a consistent, business-approved set of KPIs
- Load and validate data using Python and SQL
- Build **3 fully interactive dashboards** (Excel, Power BI, Tableau) from one data model
- Enable drill-down by employee, machine, department, buyer, region and season

---

## 📁 Project Structure

```
axon-manufacturing-analytics/

  01_Raw_Data/
    └── manufacturing_raw.xlsx

  02_Clean_Data/
    └── clean_data_manufacturing_analytics.xlsx   ← ALL TOOLS connect to this file

  03_Dashboards/
    ├── manufacturing_analytics_dashboard_excel.xlsx
    ├── manufacturing_analytics_dashboard_tableau.twbx
    ├── manufacturing_analytics_dashboard_powerbi.pbix
    ├── manufacturing_analytics_dashboard_excel.png
    ├── manufacturing_analytics_dashboard_tableau.png
    └── manufacturing_analytics_dashboard_powerbi.png

  04_SQL/
    ├── 01_manufacturing_db_schema.sql
    ├── 02_load_manufacturing_data.py
    ├── 03_manufacturing_db_validation.sql
    └── 04_manufacturing_dashboard_KPIs.sql

  05_Documentation/
    ├── Manufacturing_Project_Problem_Statement.pptx
    ├── Column_Description_of_Manufacturing_Data.docx
    ├── KPI_Metrics_List.xlsx
    ├── Schema_Guide.xlsx
    └── Axon_Manufacturing_Analytics_Showcase.pptx
```

---

## 🗃️ Dataset Overview

The dataset simulates a real-world garment manufacturing system with **1 fact table and 8 dimension tables**, totaling **10,679 production records**.

| Table | Type | Records | Key Columns |
|---|---|---|---|
| `fact_Production` | Fact | 10,679 | Doc_Num, Date_FK, Buyer_ID, Customer_Code, Employee_Code, Machine_Code, Operation_Code, Dept_ID, Item_Code, WO_Qty, Press_Qty, Processed_Qty, Produced_Qty, Rejected_Qty, Total_Qty, Total_Value, Rejection_Rate_Pct, Efficiency_Rate_Pct, Machine_Utilization_Pct, Wastage_Rate |
| `dim_Item` | Dimension | 10,000 | Item_Code, Item_Name, Department_Name, Item_Category |
| `dim_Customer` | Dimension | 9,944 | Customer_Code, Customer_Name, Customer_Type, City, Active |
| `dim_Employee` | Dimension | 899 | Employee_Code, Employee_Name, Department, Level |
| `dim_Machine` | Dimension | 86 | Machine_Code, Operation_Code, Operation_Name, Avg_Daily_Cost, Machine_Type, Status |
| `dim_Date` | Dimension | 365 | Date, Day, Day_Name, Week_Num, Month_Num, Month_Name, Quarter, Year, Is_Weekend, Season |
| `dim_Buyer` | Dimension | 4 | Buyer_ID, Buyer_Name, Region, Founded_Year, Segment |
| `dim_Department` | Dimension | 4 | Dept_ID, Dept_Name, Category, Head_Count_Range, Floor |
| `dim_Operation` | Dimension | 10 | Operation_Code, Operation_Name, Standard_Cost_Per_Hour, Is_Automated |

A full field-by-field glossary of the original source columns (Buyer, Doc Num, WO Qty, Press Qty, Rejected Qty, etc.) is documented in `05_Documentation/Column_Description_of_Manufacturing_Data.docx`.

### Entity Relationship

`fact_Production` sits at the center of a star schema, joined to every dimension table on its business key:

```
                dim_Date        dim_Buyer        dim_Customer
                     \\              |               /
                      \\             |              /
dim_Item ───────────  fact_Production  ─────────── dim_Employee
                      /             |              \\
                     /              |               \\
              dim_Department   dim_Machine ─── dim_Operation
```

---

## 🎯 Objectives

- Design a **normalized relational schema** (1 fact + 8 dimension tables) to store production data
- Load and validate data in MySQL using **Python (pandas + SQLAlchemy)**
- Write **SQL queries** to compute KPIs and cross-check dashboard totals
- Build **3 fully interactive dashboards** (Excel, Power BI, Tableau) from a single master data source
- Enable filtering by Buyer, Department, Region, Season and Month
- Identify the biggest sources of rejection and wastage — by employee, machine and department

---

## 📊 Problem Statement & KPIs

Axon needed a standardized way to monitor production quality and output. The following **10 KPIs** were identified and implemented across all three dashboards:

| # | KPI | Description |
|---|---|---|
| 1 | **Manufacture Qty** | Total quantity of items produced in the period |
| 2 | **Rejected Qty** | Number of units that failed quality checks |
| 3 | **Processed Qty** | Quantity of items that completed production stages |
| 4 | **Wastage Rate %** | Average share of materials/output lost during production |
| 5 | **Employee-wise Rejected Qty** | Rejection count attributed to each employee |
| 6 | **Machine-wise Rejected Qty** | Top 5 machines by rejected quantity |
| 7 | **Production Comparison Trend** | Monthly produced-quantity trend |
| 8 | **Manufacture vs Rejected** | Produced vs. rejected quantity, overall |
| 9 | **Department-wise Manufacture vs Rejected** | Department-level breakdown of output vs. rejects |
| 10 | **Buyer-wise Production** | Production volume by buyer (H&M, Nike, Uniqlo, Zara) |

All KPI queries are available in `04_SQL/04_manufacturing_dashboard_KPIs.sql`.

### Calculated Fields Behind the Dashboards

A few KPIs needed tool-level calculated fields/measures rather than a plain aggregate. These are documented in `05_Documentation/KPI_Metrics_List.xlsx`:

| Measure | Purpose | Logic |
|---|---|---|
| Final Processed Qty | Counts only units that completed the final process step | `IF [Is Final Process] = TRUE THEN [Processed Qty] END` |
| Total Wastage % | Wastage relative to good output | `[Rejected Qty] / ([Manufactured Qty] − [Rejected Qty])` |
| Wastage % | Wastage relative to processed output | `SUM([Rejected Qty]) / SUM([Processed Qty])` |
| Processed Qty | Net good output | `[Manufactured Qty] − [Rejected Qty]` |
| Date Rejected Qty | Rejected quantity for a selected date (parameter-driven) | `IF [Doc Date] = [Select Date] THEN [Rejected Qty] ELSE 0 END` |
| Rejected Qty F | Rejected quantity fixed at WO/Form-Type level | `{FIXED [WO Number],[Form Type] : SUM([Rejected Qty])}` |
| Total Manufactured Qty | Manufactured quantity by MTD / YTD / selected date | `IF [Select YTD/MTD]='MTD' THEN [MTD Man Qty] ELSEIF ... END` |

---

## 🛠️ Tech Stack

| Layer | Tools Used |
|---|---|
| **Data Cleaning** | Microsoft Excel ·  Power Query Editor|
| **Database** | MySQL |
| **Data Loading in MySQL Workbench** | Python · pandas · SQLAlchemy |
| **Querying & KPIs** | SQL |
| **Dashboarding** | Microsoft Excel · Power BI · Tableau |
| **Version Control** | Git & GitHub |

---

## 💡 Sample Insights

Based on the dashboard analysis:

- 🏭 **60.05M units** manufactured in total, with **491.02K units (0.83%)** rejected — a tightly controlled wastage rate
- 🧵 **Uniqlo** is the top buyer by volume (~16M units), ahead of Zara, H&M and Nike (~15M each)
- 👷 **Amit Kumar (141.66K)** and **Pooja Patel (133.86K)** show the highest employee-wise rejected quantities
- ⚙️ **Machine MC027** alone accounts for **80.05K** rejected units — the top machine-level quality issue
- 📅 Monthly production **peaks in March (5.40M units)** and dips in February and September — useful for capacity planning
- 🏢 Output is evenly spread across departments — Footwear, Knitwear, Printed Fabric and Woven Labels each contribute roughly **15M units**

---

## 📸 Dashboard Screenshots

### 📊 Excel Dashboard
![Excel Dashboard](03_Dashboards/manufacturing_analytics_dashboard_excel.png)

---

### 📊 Power BI Dashboard
![Power BI Dashboard](03_Dashboards/manufacturing_analytics_dashboard_powerbi.png)

---

### 📊 Tableau Dashboard
![Tableau Dashboard](03_Dashboards/manufacturing_analytics_dashboard_tableau.png)

##### 🌐 Tableau Public Link

🔗 **[View Live Tableau Dashboard →](#)**
*(https://public.tableau.com/views/manufacturing_analytics_dashboard_tableau/Dashboard?:language=en-US&publish=yes&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)*

---

## 📄 License

This project was completed as part of an internship at **AI Varient**.
The dataset was provided by the **AI Varient project mentor** for internship and training purposes.
This project is intended to demonstrate data analytics, dashboard design, and database management skills.
It is not intended for commercial use.
Feel free to use this project as a learning reference.

---

## 👤 Author

**Yash Patil**
- 💼 [LinkedIn](https://www.linkedin.com/in/yashpatil03/)
