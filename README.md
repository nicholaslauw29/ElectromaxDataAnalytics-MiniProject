# ElektroMax Retail Sales & Business Performance Analysis (2023–2025)

![Power BI](https://img.shields.io/badge/Power%20BI-DAX%20%26%20Power%20Query%20(M)-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-PostgreSQL-336791?style=for-the-badge&logo=postgresql&logoColor=white)
![Data Modeling](https://img.shields.io/badge/Data%20Modeling-Star%20Schema-074684?style=for-the-badge)
![Presentation](https://img.shields.io/badge/Portfolio%20Deck-PowerPoint%20(.pptx)-D24726?style=for-the-badge&logo=microsoftpowerpoint&logoColor=white)

> **End-to-End Data Analytics Case Study — Power BI Interactive Dashboard & SQL Business Analysis**  
> Evaluating 3 years of retail electronics performance (**56,728 cleaned transactions · 10 branches · 4 regions · 30 SKUs · 521 customers**) from raw dirty Excel data through **Power Query (M)** cleaning, **Star Schema SQL** querying, and a **3-page Power BI Dashboard**.
>
> 📎 **Quick Links:** [📊 Executive PowerPoint Presentation (`.pptx`)](presentation/ElektroMax_Analytics_Portfolio.pptx) · [📈 Power BI Report (`.pbix`)](powerbi/ElektroMax_Sales_Dashboard.pbix) · [📋 Power BI Template (`.pbit`)](powerbi/ElektroMax_Sales_Dashboard.pbit) · [🗄️ SQL Schema (`ElectroMax Project.sql`)](ElectroMax%20Project.sql) · [🧮 SQL Study Case (`Electromax Study Case.sql`)](Electromax%20Study%20Case.sql) · [⚙️ Power Query M Scripts](powerbi/power_query_m_en.pq)

---

## Executive Summary (30-Second Recruiter View)

| Metric | 2023 | 2024 | 2025 | 3-Year Summary / Context |
|---|---:|---:|---:|---|
| **Dashboard Total Revenue** | **Rp97,06bn** | **Rp98,27bn** (`+1,25%`) | **Rp95,40bn** (`-2,92%`) | **Rp290,73bn** cumulative (`IDR 247,09B` Completed in SQL) |
| **Gross Profit** | **Rp29,91bn** | **Rp30,43bn** (`+1,71%`) | **Rp29,47bn** (`-3,15%`) | **Rp89,81bn** cumulative across all 10 branches |
| **Gross Profit Margin (GPM)** | **30,82%** | **30,96%** | **30,89%** | Highly resilient within a tight `30,82%–30,96%` band |
| **Total Transactions** | **18.948** | **18.960** (`+0,06%`) | **18.820** (`-0,74%`) | **56.728** cleaned orders (`48.182` Completed · `0` unsold SKUs) |
| **Average Ticket Size** | **Rp5,12M** | **Rp5,18M** | **Rp5,07M** (`-2,20%`) | 2025 revenue dip driven by smaller basket size, not order loss |

### Top 3 Headline Insights
1. **2025 Big-Ticket Basket Dip (`-2,92% YoY`) & Strong Q4 Seasonality:** Annual transactions barely declined (`-0,74%`) and active customers stayed constant (`521`), proving 2025's `-2,92%` revenue contraction came from a **`-2,20%` drop in Average Ticket Size** (`Rp5,18M → Rp5,07M`) as big-ticket GP softened in **Refrigerator (`-5,26%`)**, **AC (`-4,05%`)**, and **Television (`-3,97%`)**—while **Vacuum Cleaner (`+6,51%` GP YoY)** and high-margin **Water Heater (`+1,31%`, `33,84%` GPM)** grew. Every December surges to **`Rp11,8bn–12,3bn` (~2× February's trough)**.
2. **Balanced Store Sales (`≤ 2,05%` Spread) vs. Skewed Target Achievement (`211%–445%`):** SQL CTE benchmarking proves all 10 stores generate remarkably uniform 3-year completed sales (**`IDR 24,22B–25,22B`**; top 5 beat the `IDR 24,71B` mean by just **`+0,10%` to `+2,05%`**). Yet Power BI shows annual target achievement swinging from **`210,86%`** (*Pondok Indah Mall*, despite #1 2025 revenue of `Rp10,12bn`) to **`445,40%`** (*Palembang Indah*, `Rp9,62bn`) due to unequal monthly store targets.
3. **Regional Luxury Demand, 80% Cashless Adoption & Flat Loyalty Tiers:** SQL Multi-JOIN analysis of December 2025's Top 5 completed orders reveals **multi-unit (2–3x) premium purchases** (`LG 55" OLED 4K TV` & `Panasonic Side by Side 500L`) across **Jakarta, Semarang, and Bandung**, while member brand analysis shows **Daikin (`IDR 11,70M`)** and **LG (`IDR 9,94M`)** lead average ticket size. On the customer side, **~80% of transactions are cashless**, **97% of promotional revenue** comes from just two mechanics (`Flash Sale Weekend` `16%` & `Bundling AC + Instalasi` `15%`), and all 4 loyalty tiers (`Regular`, `Silver`, `Gold`, `Platinum`) exhibit **identical `~36 tx/yr` purchase frequency**.

![Power BI Executive Overview 2025](images/01_executive_overview_dashboard%202025.png)

---

## 1. Business Context & Questions Answered

**ElektroMax** is a fictional multi-branch Indonesian home electronics retailer operating **10 stores across 4 regions** (`Region 1` Greater Jakarta, `Region 2` West/Central/East Java & Yogyakarta, `Region 3` Sumatra, and `Region 4` Sulawesi) with **30 SKUs** across 8 subcategories (`Television`, `AC`, `Refrigerator`, `Washing Machine`, `Microwave`, `Water Heater`, `Vacuum Cleaner`, and `Small Appliance`).

Following the **5-part case-study portfolio framework** (*Business Context → Data & Process → Step-by-Step Analysis → Observation vs. Insight → Actionable Recommendations*), this project combines **SQL** and **Power BI** to answer core business questions:

- **SQL Business Study Case ([`Electromax Study Case.sql`](Electromax%20Study%20Case.sql)):**
  1. What are the **top 5 highest-value completed transactions in December 2025**, which products drove them, and from which **stores and cities** were they sold?
  2. Are there any **unsold products (`zero sales`)** across the 30-SKU catalog?
  3. What is the **total completed sales per store**, and which stores exceed **IDR 24 Billion**?
  4. Among registered members (excluding walk-in customers), which **top 5 brands with at least 1,000 transactions** achieve the **highest average transaction value**?
  5. Which products are priced **above the catalog average regular price**?
  6. What is the **company-wide average sales per store**, which stores exceed that average, and **by what percentage** (to inform store reward allocation)?
- **Power BI Multi-Year Interactive Analysis ([`ElektroMax_Sales_Dashboard.pbix`](powerbi/ElektroMax_Sales_Dashboard.pbix)):**
  - How did **Total Revenue, Gross Profit, GPM %, Transactions, and Store Target Achievement %** evolve from **2023 to 2025**?
  - How do **regions, store ticket sizes, quarterly subcategory trends, and subcategory profit margins** compare?
  - Who are ElektroMax's core buyers (**age, gender, payment methods, loyalty segments**), and which **promotions** drive revenue?

> *Disclaimer: All datasets (transactions, products, customers, employees, stores, and promotions) are fictional educational data created for portfolio demonstration.*

---

## 2. Data Architecture & Power Query (M) Cleaning Process

### 2.1 Star Schema Database Design ([`ElectroMax Project.sql`](ElectroMax%20Project.sql))
The relational database and Power BI semantic model share a **7-table Star Schema** (`6 Dimension Tables` created first, followed by `fact_sales` enforcing 6 `FOREIGN KEY` relationships):

```mermaid
erDiagram
    fact_sales ||--o{ dim_products : "product_id"
    fact_sales ||--o{ dim_time : "time_id"
    fact_sales ||--o{ dim_customers : "customer_id"
    fact_sales ||--o{ dim_stores : "store_id"
    fact_sales ||--o{ dim_employees : "employee_id"
    fact_sales ||--o{ dim_promotions : "promotion_id"
    dim_stores ||--o{ dim_employees : "store_id"
```

### 2.2 Raw-to-Clean ETL Audit (Power Query M)
Raw source sheets in `dataset_elektronik_dirty.xlsx` contained duplicate primary keys, mixed data types, null values, and inconsistent Indonesian text labels. All 7 tables were cleaned and standardized into English in Power Query ([`powerbi/power_query_m_en.pq`](powerbi/power_query_m_en.pq)):

| Table | Raw Data Defects Audited | Power Query (M) Cleaning & Standardization | Clean Result |
|---|---|---|---|
| **`fact_sales`** | `56,748` raw rows (**20 duplicate IDs**); **27 payment variants** (`Q-RIS`, `qris`, `K. Kredit`, `CC`, `Tunai `); **12 status variants** (`Selesai`, `Done`, `Sukses`, `Retur`, `Dikembalikan`) | `Table.Distinct` on `sales_id`; normalized into 5 English payment methods & 3 statuses; typed monetary fields as `id-ID` `Currency.Type` | **56,728** unique orders (`48,182` Completed) |
| **`dim_products`** | `31` raw rows (**1 duplicate ID**); **22 brand casing typos** (`lg`, `SAMSUNG`, `Sharp `, `PANASONIC`); **2 null subcategories** | Deduplicated `product_id`; trimmed whitespace; imputed null `subcategory` (`Microwave`); normalized brand casing & translated categories | **30** active SKUs across **8** subcategories |
| **`dim_time`** | Mixed `is_weekend` values (`0`, `1`, `"Tidak"`, `"Ya"`); localized date strings | Parsed `date` (`id-ID`); unified binary `0`/`1` `is_weekend` flag; translated English day & month names | **1,096** calendar days (`2023–2025`) |
| **`dim_customers`** | **8 segment casing variants** (`REGULAR`, `GOLD`, `SILVER`, `PLATINUM`); inconsistent city capitalization (`jakarta pusat`, `MEDAN`) | Deduplicated `customer_id`; normalized 4 loyalty segments & city/province names; parsed `id-ID` dates | **521** customers (`520` members + `1` Walk-in) |
| **`dim_stores` / `dim_employees` / `dim_promotions`** | Datetime timestamps on date columns; blank-row safeguards; Indonesian labels | Deduplicated PKs; converted dates (`id-ID`); removed blank rows; translated English attributes | **10** stores · **30** staff · **18** promos |

> **Methodological Scope Note (Power BI Dashboard vs. SQL Queries):**  
> - **Power BI Dashboard** evaluates **all `56,728` cleaned transactions** (`Rp97,06bn` in 2023 · `Rp98,27bn` in 2024 · `Rp95,40bn` in 2025 = **`Rp290,73bn`** total) to monitor full gross demand, payment volume, and customer activity.  
> - **SQL Study Case Queries** filter `WHERE transaction_status = 'Completed'` (**`48,182` completed orders** = **`IDR 247,09B`** net settled sales; the remaining `15,06%` are `Returned` or `Pending`), except where intentionally checking unfiltered store averages.

---

## 3. SQL Business Case Analysis ([`Electromax Study Case.sql`](Electromax%20Study%20Case.sql))

All queries below come directly from **[`Electromax Study Case.sql`](Electromax%20Study%20Case.sql)** (built on **[`ElectroMax Project.sql`](ElectroMax%20Project.sql)**).

### 3.1 Year-End High-Value Transactions (`WHERE`/`BETWEEN` → `INNER JOIN` → `Multiple JOINs`)
**Business Question:** *What were the top 5 highest-value completed transactions in December 2025, which products were sold, and from which store and city?*

```sql
select sales_id, fs.product_id, quantity, net_total, payment_method, product_name, ds.store_name, ds.city
from fact_sales fs -- left table, aliased as fs
join dim_products dp -- right table
on fs.product_id = dp.product_id -- joining process
join dim_stores ds
on fs.store_id = ds.store_id
where transaction_status = 'Completed' and time_id between 20251201 and 20251231 -- between
order by net_total desc -- highest
limit 5;
```

| `sales_id` | `product_id` | `quantity` | `net_total` (IDR) | `payment_method` | `product_name` | `store_name` | `city` |
|---:|---:|---:|---:|---|---|---|---|
| 54608 | 3 | 3 | 47,997,000 | Bank Transfer | LG 55" OLED 4K TV | ElektroMax Pondok Indah Mall | South Jakarta |
| 54441 | 16 | 3 | 37,497,000 | 0% Installment | Panasonic Side by Side 500L | ElektroMax Grand Indonesia | Central Jakarta |
| 55673 | 16 | 3 | 37,497,000 | Bank Transfer | Panasonic Side by Side 500L | ElektroMax Paragon Mall | Semarang |
| 56125 | 6 | 3 | 34,497,000 | Credit Card | Philips 65" 4K Ambilight TV | ElektroMax Grand Indonesia | Central Jakarta |
| 54630 | 3 | 2 | 31,998,000 | QRIS | LG 55" OLED 4K TV | ElektroMax Paris Van Java | Bandung |

- **Multi-Unit Premium Appliances:** All 5 top year-end transactions came from multi-unit (`2–3 units`) purchases of flagship large-screen TVs and Side-by-Side Refrigerators, led by **LG 55" OLED 4K TV** (appearing twice for nearly **IDR 80M** combined).
- **Jakarta Leadership + Regional Purchasing Power:** Jakarta captured 3 of the Top 5 spots (*Pondok Indah Mall* at `IDR 48,00M` and two *Grand Indonesia* deals totaling `IDR 71,99M`), while **Semarang (*Paragon Mall*, `IDR 37,50M`)** and **Bandung (*Paris Van Java*, `IDR 32,00M`)** proved strong premium year-end purchasing power outside Greater Jakarta.

---

### 3.2 Zero-Sales Catalog Audit (`LEFT JOIN` + `IS NULL`)
**Business Question:** *Which products have zero sales at all?*

```sql
select dp.product_id, product_name, sales_id
from dim_products dp
left join fact_sales fs
on dp.product_id = fs.product_id
where fs.sales_id is null;
```
- **Result:** `0 rows returned` — **100% of the 30 products** in `dim_products` have active sales history, confirming zero dead-stock SKUs.

---

### 3.3 Store Sales Aggregation & IDR 24B Threshold (`GROUP BY` + `HAVING`)
**Business Question:** *What is the total completed sales per store, and which stores exceed IDR 24 Billion?*

```sql
select ds.store_name, sum(fs.net_total) as total_sales
from fact_sales fs
join dim_stores ds
on fs.store_id = ds.store_id
where fs.transaction_status = 'Completed'
group by ds.store_name
having sum(fs.net_total) > 24000000000
order by total_sales desc;
```
- **Result:** **All 10 branches** exceed `IDR 24 Billion` in 3-year completed revenue, tightly distributed from **ElektroMax Palembang Indah (`IDR 25,215,795,910`)** and **Mall of Indonesia (`IDR 25,037,340,350`)** to **Trans Studio (`IDR 24,216,394,800`)**.

---

### 3.4 Top 5 Member Brands by Average Transaction Value (`GROUP BY` + `HAVING >= 1000`)
**Business Question:** *Show the top 5 brands with the highest average transaction value specifically from registered members (`customer_id != 1`), limited to brands with at least 1,000 completed transactions.*

```sql
select dp.brand, avg(fs.net_total) as avg_transaction, count(*) as total_transactions
from fact_sales fs
join dim_products dp
on fs.product_id = dp.product_id
where fs.transaction_status = 'Completed' and fs.customer_id != 1
group by dp.brand
having count(*) >= 1000
order by avg_transaction desc
limit 5;
```

| `brand` | `avg_transaction` (IDR) | `total_transactions` |
|---|---:|---:|
| **Daikin** | 11,697,750 | 1,043 |
| **LG** | 9,944,662 | 5,666 |
| **Mitsubishi** | 7,129,781 | 1,115 |
| **TCL** | 6,249,318 | 1,495 |
| **Samsung** | 4,999,681 | 11,656 |

- **Insight:** **Daikin (`IDR 11,70M`)** and **LG (`IDR 9,94M`)** command the largest member basket sizes, whereas **Samsung (`11,656` orders, `IDR 5,00M` avg)** serves as ElektroMax's high-frequency volume anchor.

---

### 3.5 Above-Average Priced Products (`Subquery in WHERE`)
**Business Question:** *Which products are priced above the average regular price of all products?*

```sql
select product_name, brand, regular_price
from dim_products
where regular_price > (
    select avg(regular_price) from dim_products
)
order by regular_price desc;
```
- **Result:** **12 of 30 SKUs** sit above the catalog mean price, topped by **LG 55" OLED 4K TV (`IDR 15,999,000`)**, **Panasonic Side by Side 500L (`IDR 12,499,000`)**, **Philips 65" 4K Ambilight TV (`IDR 11,499,000`)**, **Daikin AC Split 2 PK Inverter (`IDR 9,299,000`)**, and **Dyson Cordless Vacuum V11 (`IDR 8,999,000`)**.

---

### 3.6 Outperforming Stores vs. Company Average for Reward Allocation (`Subquery` → `CTE`)
**Business Question:** *Which stores beat the company-wide average store sales, and by what percentage did they exceed the average so top branches can be rewarded?*

```sql
with total_per_store as (
select ds.store_name, sum(fs.net_total) as total_sales
    from fact_sales fs
    join dim_stores ds
    on fs.store_id = ds.store_id
    where fs.transaction_status = 'Completed'
    group by ds.store_name
),
company_average as (select avg(total_sales) as avg_total from total_per_store)

select
    tps.store_name,
    tps.total_sales,
    ca.avg_total,
    round(((tps.total_sales - ca.avg_total) / ca.avg_total) * 100, 2) pct_above_average
from total_per_store tps, company_average ca
where tps.total_sales > ca.avg_total
order by tps.total_sales desc;
```

| `store_name` | `total_sales` (IDR) | `avg_total` (IDR) | `pct_above_average` |
|---|---:|---:|---:|
| ElektroMax Palembang Indah | 25,215,795,910 | 24,709,389,708 | **+2.05%** |
| ElektroMax Mall of Indonesia | 25,037,340,350 | 24,709,389,708 | **+1.33%** |
| ElektroMax Sun Plaza | 24,952,494,380 | 24,709,389,708 | **+0.98%** |
| ElektroMax Tunjungan Plaza | 24,859,780,670 | 24,709,389,708 | **+0.61%** |
| ElektroMax Pondok Indah Mall | 24,732,945,740 | 24,709,389,708 | **+0.10%** |

- **Insight:** Five branches exceed the `IDR 24,71B` completed-sales average, but the #1 branch (*Palembang Indah*) leads the company mean by **only `+2,05%` (`~IDR 506M` over 3 years)**—meaning store reward decisions must weigh store scale, target calibration, and profit margin alongside raw revenue.

---

## 4. Power BI 3-Page Dashboard Showcase (2023–2025)

The interactive Power BI report ([`powerbi/ElektroMax_Sales_Dashboard.pbix`](powerbi/ElektroMax_Sales_Dashboard.pbix)) is structured into **3 analytical pages** powered by **25 custom DAX measures** (`SAMEPERIODLASTYEAR`, `DIVIDE`, `ALLSELECTED`, `DISTINCTCOUNT`).

### Page 1 — Executive Overview (`2023` · `2024` · `2025`)
- **Multi-Year Trajectory:** Revenue rose **`+1,25%`** in 2024 (`Rp97,06bn → Rp98,27bn`) before dipping **`-2,92%`** in 2025 (`Rp95,40bn`), while Gross Profit Margin held remarkably steady (`30,82% → 30,96% → 30,89%`).
- **Recurring Seasonality:** Every year follows a clear cycle—bottoming in **February (`Rp5,7bn–6,1bn`)**, rising in **August (`Rp8,7bn–9,1bn`)**, and peaking in **December (`Rp11,8bn–12,3bn`)**.
- **Store Achievement %:** Overall target achievement exceeded `240%` every year (`245,09%` in 2023; `248,16%` in 2024; `240,91%` in 2025), with *Palembang Indah* consistently posting the highest `Achievement %` (`445%–470%`) due to its lower monthly target baseline.

<details>
<summary><b>Click to view 2023 & 2024 Executive Overview Dashboard Screenshots</b></summary>

#### Executive Overview — 2024 (`Rp98,27bn` | `+1,25% YoY`)
![Executive Overview 2024](images/01_executive_overview_dashboard%202024.png)

#### Executive Overview — 2023 (`Rp97,06bn` Baseline)
![Executive Overview 2023](images/01_executive_overview_dashboard%202023.png)

</details>

---

### Page 2 — Product & Regional Analysis (`2023` · `2024` · `2025`)
![Power BI Product Analysis 2025](images/02_product_analysis_2025.png)

- **Regional Distribution (2025):** **Region 2** leads at **`40,25%` (`Rp38,40bn`, 4 stores)**, followed by **Region 1 (`29,89%`, `Rp28,52bn`, 3 stores)**, **Region 3 (`19,65%`, `Rp18,75bn`, 2 stores)**, and **Region 4 (`10,21%`, `Rp9,74bn`, 1 store)**—showing each store averages ~10% of national sales regardless of island.
- **Volume Anchors vs. Margin Leaders:** In 2025, `Television` (`25,38%`), `AC` (`23,97%`), `Refrigerator` (`15,94%`), and `Washing Machine` (`14,86%`) generate **`80,15%`** of revenue and surge steeply in Q4. However, **Television carries the lowest GPM (`29,98%`)**, whereas **Water Heater (`33,84%` GPM)** and **Small Appliance (`33,76%` GPM)** deliver nearly **+4 percentage points higher margin**.
- **2025 Category Divergence:** While big-ticket Gross Profit contracted (`Refrigerator -5,26%`, `AC -4,05%`, `Television -3,97%`), **Vacuum Cleaner (`+6,51%` GP YoY)**, **Water Heater (`+1,31%` GP YoY)**, and **Washing Machine (`+0,46%` GP YoY)** achieved positive profit growth.

<details>
<summary><b>Click to view 2023 & 2024 Product Analysis Dashboard Screenshots</b></summary>

#### Product Analysis — 2024
![Product Analysis 2024](images/02_product_analysis_2024.png)

#### Product Analysis — 2023
![Product Analysis 2023](images/02_product_analysis_2023.png)

</details>

---

### Page 3 — Customer, Payment & Promotion Analysis (`2023` · `2024` · `2025`)
![Power BI Customer Analysis 2025](images/03_customer_analysis_2025.png)

- **Core Customer Profile:** Active customer count remained rock-solid at **`521`** across all 3 years (`Avg. Frequency: 36,12` orders/yr in 2025). Shoppers aged **36–45 (`34,13%`)** and **25–35 (`31,89%`)** generate **`66,02%`** of revenue, with **Female (`Rp50bn`)** slightly outspending **Male (`Rp45bn`)**.
- **80% Cashless Checkout:** In 2025 (`18.820` orders), **Bank Transfer (`25,43%`)**, **QRIS (`24,73%`)**, **Credit Card (`20,37%`)**, and **0% Installment (`9,44%`)** account for **`79,97%`** of transactions vs. **Cash (`20,03%`)**.
- **Loyalty Tier Flatness:** Across `Regular` (`Rp49,22bn`), `Platinum` (`Rp16,84bn`), `Gold` (`Rp15,53bn`), and `Silver` (`Rp13,81bn`), per-customer **Avg. Frequency (`35,88 – 36,67`)** and **Gross Profit Margin (`30,73% – 30,99%`)** are virtually identical—indicating higher loyalty tiers are not yet driving higher repeat frequency.
- **Two-Campaign Promotional Concentration:** Non-promotional orders drive **`68%`** of 2025 revenue (`Rp64,47bn`). Almost all promotional revenue comes from **Flash Sale Weekend (`Rp15,62bn`, `16%`)** and **Bundling AC + Instalasi (`Rp14,20bn`, `15%`)**, whereas seasonal calendar promos (*Lebaran, HUT RI, 11.11, 12.12, Year-End Sale*) contribute only **`~1%`** combined.

<details>
<summary><b>Click to view 2023 & 2024 Customer Analysis Dashboard Screenshots</b></summary>

#### Customer Analysis — 2024
![Customer Analysis 2024](images/03_customer_analysis_2024.png)

#### Customer Analysis — 2023
![Customer Analysis 2023](images/03_customer_analysis_2023.png)

</details>

---

## 5. Observation vs. True Business Insight

| Area | Surface Observation ❌ | True Business Insight ✅ |
|---|---|---|
| **2025 Revenue Dip** | *"Total revenue dropped `-2,92%` in 2025 from `Rp98,27bn` to `Rp95,40bn`."* | Customer retention (`521`) and order volume (`-0,74%`) stayed intact; the dip came from a **`-2,20%` contraction in Average Ticket Size (`Rp5,18M → Rp5,07M`)** due to Q3–Q4 softness in big-ticket TVs, ACs, and Refrigerators—while **Vacuum Cleaners (`+6,51%` GP YoY)** and high-margin **Water Heaters (`33,84%` GPM, `+1,31%`)** grew. |
| **Store Targets & Rewards** | *"Palembang Indah is the top store at `445%` target achievement, while Pondok Indah is at `211%`."* | SQL CTE benchmarking proves all 10 stores generate nearly identical sales (`IDR 24,22B–25,22B` completed; top 5 beat mean by **`≤ 2,05%`**), and *Pondok Indah Mall* actually ranked **#1 in 2025 revenue (`Rp10,12bn`)**. Wide `Achievement %` swings stem from unequal monthly store targets rather than weak store execution. |
| **Premium & Regional Demand** | *"LG TVs and Samsung appliances are top sellers."* | SQL Multi-JOIN and Brand `HAVING (>= 1,000 tx)` uncover two distinct roles: **Samsung** drives mass member transaction volume (`11,656` orders, `IDR 5,00M` avg), while **Daikin (`IDR 11,70M`)** and **LG (`IDR 9,94M`)** drive multi-unit (`2–3x`) luxury baskets—with **Semarang and Bandung** matching Jakarta in Dec 2025's Top 5 orders. |
| **CRM & Promotions** | *"Regular customers generate the most revenue (`Rp49,22bn`), and `35,24%` of transactions use promotions."* | `Regular` leads solely due to headcount—**Avg. Frequency (`~36 tx/yr`) and GPM (`~30,9%`) are flat across all 4 tiers**, signaling weak VIP differentiation. Meanwhile, **97% of promotional revenue** depends on just 2 evergreen promos (`Flash Sale Weekend` & `Bundling AC`), leaving seasonal holiday campaigns underutilized (`~1%`). |

---

## 6. Actionable Business Recommendations

| Priority Action | Supporting Evidence (SQL & Power BI) | Recommended Business Decision | Expected Impact |
|---|---|---|---|
| **1. Lift Avg Ticket via High-Margin Bundles** | 2025 Avg Ticket fell `Rp5,18M → Rp5,07M`; TV GPM is `29,98%` vs. Water Heater (`33,84%`) & Small Appliance (`33,76%`); `Bundling AC + Instalasi` drives `15%` of total revenue | Replicate the successful AC bundle model by pairing Q3–Q4 big-ticket `Television` & `Refrigerator` sales with high-margin `Water Heater` & `Small Appliance` add-ons | Restores Avg Ticket Size above `Rp5,2M` while lifting blended Gross Profit Margin |
| **2. Re-Baseline Store Targets & Bonus Scorecards** | SQL CTE shows top 5 stores beat the `IDR 24,71B` mean by only `0,10%–2,05%`, while monthly targets create `211%–445%` achievement skews | Recalibrate monthly store targets toward actual historical capacity (`~Rp9,5bn/yr`) and incorporate **Store GPM %** and **Average Ticket Size** into store reward KPIs | Fair, balanced performance incentives across Flagship, Regular, and Outlet branches |
| **3. Expand Multi-Unit & Cashless Offers Regionally** | Dec 2025 Top 5 SQL deals were `2–3 unit` orders across Jakarta, Semarang & Bandung; `Region 2` holds `40,25%` revenue share; `80%` of checkout is cashless | Pre-allocate premium `LG`, `Daikin`, and `Panasonic` multi-unit stock across Region 2 & Region 3 ahead of Q4, backed by `Bank Transfer`, `QRIS`, and `0% Installment` promos | Captures high-value year-end multi-unit demand outside Greater Jakarta |
| **4. Differentiate Platinum & Gold Loyalty Perks** | `Platinum`, `Gold`, `Silver`, and `Regular` segments all average `~36 tx/yr` and `~30,9%` GPM; calendar holiday promos generate `~1%` of revenue | Launch tier-exclusive `Platinum`/`Gold` benefits (priority 0% installment upgrades, multi-unit rebates) and revamp Q1 (February trough) & Q4 holiday campaigns | Increases repeat purchase frequency and basket size among top-tier members |

---

## 7. Repository Structure

```text
Data Analytics portfolio/
├── README.md                                       # Main GitHub portfolio documentation
├── ElectroMax Project.sql                          # Star Schema PostgreSQL DDL (7 tables)
├── Electromax Study Case.sql                       # SQL business case queries & analytical notes
├── presentation/
│   └── ElektroMax_Analytics_Portfolio.pptx         # 14-slide Executive PowerPoint Deck
├── powerbi/
│   ├── ElektroMax_Sales_Dashboard.pbix             # Interactive Power BI Report (3 pages, 25 DAX measures)
│   ├── ElektroMax_Sales_Dashboard.pbit             # Power BI Template file
│   ├── power_query_m_en.pq                         # Power Query (M) ETL cleaning & standardization scripts
│   └── power_query_cleaning_summary.md             # Data cleaning documentation
├── sql/
│   ├── 01_schema_star_model.sql                    # Copy of ElectroMax Project.sql
│   └── 02_business_analysis_queries.sql            # Copy of Electromax Study Case.sql
├── data/                                           # Cleaned English Star Schema CSV datasets
│   ├── fact_sales.csv                              # 56,728 transactions
│   ├── dim_products.csv                            # 30 SKUs
│   ├── dim_time.csv                                # 1,096 days (2023–2025)
│   ├── dim_customers.csv                           # 521 customers
│   ├── dim_stores.csv                              # 10 branches
│   ├── dim_employees.csv                           # 30 employees
│   └── dim_promotions.csv                          # 18 promotion records
└── images/                                         # Authentic Power BI Dashboard Screenshots (2023–2025)
    ├── 01_executive_overview_dashboard 2023.png
    ├── 01_executive_overview_dashboard 2024.png
    ├── 01_executive_overview_dashboard 2025.png
    ├── 02_product_analysis_2023.png
    ├── 02_product_analysis_2024.png
    ├── 02_product_analysis_2025.png
    ├── 03_customer_analysis_2023.png
    ├── 03_customer_analysis_2024.png
    └── 03_customer_analysis_2025.png
```

Disclaimer: The data are fiction; it is only mini-project purpose
