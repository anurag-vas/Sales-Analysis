# Olist E-Commerce Sales Analysis | PostgreSQL + Power BI

End-to-end analysis of the Brazilian Olist marketplace (2016–2018): data modelled in PostgreSQL, one fact table, and a Power BI report connected with **DirectQuery**.

![Executive overview](screenshots/01_executive_overview.png)

## Business problem
A marketplace sells through thousands of sellers across Brazil. Management needs to know where sales come from, how reliably orders arrive, how customers pay, and what drives poor reviews.

## Architecture
```mermaid
flowchart LR
    A[Olist CSV files] --> B[PostgreSQL tables]
    B --> C[Indexes and joins]
    C --> D[bi_fact_sales]
    D -- DirectQuery --> E[Power BI report]
```
- **Grain:** one row per order item in `bi_fact_sales`.
- **Date table:** `Dim_Date` (DAX) related to `purchase_date`.
- **Measures:** revenue, orders, AOV, on-time %, late %, rating, YTD, YoY, rolling 30 days ([full list](powerbi/dax_measures.dax)).

## Business questions and solutions

| Business question | Finding | Recommended action |
|---|---|---|
| Are deliveries on time? | 93.23% of delivered orders arrived by the estimated date; 6.77% were late. | Track late % monthly and review the worst states and carriers. |
| Does lateness affect satisfaction? | Average rating is about 4.2 for on-time orders and 2.3 for late ones. | Treat late delivery as a top priority; warn customers early when a delay is likely. |
| Which regions need attention? | On-time rate is about 88% in RJ and BA, against about 95.5% in SP. | Review carrier performance and delivery estimates for RJ and BA first. |
| Where is demand concentrated? | SP has about 42% of orders, followed by RJ (13%) and MG (12%). | Protect service levels in SP and test growth campaigns in other states. |
| How do customers pay? | About 77% of orders use credit card (3.6 installments on average) and 20% use boleto. | Keep installment options prominent; test incentives that speed up boleto payment. |
| Which categories matter most? | Health & beauty, watches & gifts and bed, bath & table lead revenue. | Prioritise stock and seller quality in these categories. |

The recommendations are suggestions drawn from the patterns above; they have not been tested.

## Dashboard pages
| Page | What it answers |
|---|---|
| [Executive overview](/Dashboard/Overview%20Executive%20Dashboard.png) | Headline KPIs, order status, top categories |
| [Sales trend](/Dashboard/Sales%20Trend.png) | Year-on-year, rolling 30 days, YTD |
| [Category & product](/Dashboard/Category%20&%20Product.png) | Revenue share, AOV against orders, ratings |
| [Customer](/Dashboard/Customer.png) | Revenue by state and city |
| [Seller](/Dashboard/Seller.png) | Top sellers and seller locations |
| [Delivery & logistics](   /Dashboard/Delivery%20and%20Logistics.png) | Late %, delivery days |
| [Payments](/Dashboard/Payments.png) | Payment mix and installments |
| [Reviews](/Dashboard/Reviews.png) | Rating distribution, late against on time |
| [Drill-through](/Dashboard/Payments.png) | Single-category detail |

## Repository structure
```
├── README.md
├── sql/            01 tables · 02 load · 03 indexes · 04 fact table · 05 checks
├── powerbi/        .pbix report and DAX measures
└── screenshots/    dashboard pages
```

## How to run
1. Download the [Brazilian E-Commerce dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) from Kaggle.
2. Create a PostgreSQL database named `olist_db`.
3. Run the scripts in `sql/` in order, using `psql` from the folder with the CSV files.
4. Open `powerbi/olist_sales_analysis.pbix` in Power BI Desktop and enter your database credentials.

## Tools
PostgreSQL · SQL (CTEs, aggregation, indexing) · Power BI (DirectQuery, DAX, drill-through)
