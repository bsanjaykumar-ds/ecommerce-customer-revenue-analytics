# E-commerce Sales, Customer Behaviour & Business Performance Analysis

> Synthetic data, generated for portfolio use. Company: a fictional India-based online retailer. Currency: INR. Period: 1 Jan 2024 to 30 Nov 2026.

## 1. Tables

| Table | Rows | One row means | Columns |
|---|---|---|---|
| customers | 5,262 | a customer account | customer_id (PK), first_name, last_name, gender, age, email, signup_date, location_id (FK, home), acquisition_channel |
| products | 200 | a product | product_id (PK), product_name, category, sub_category, brand, cost_price, list_price, launch_date |
| orders | 18,924 | an order | order_id (PK), customer_id (FK), order_date, order_status, shipping_location_id (FK), sales_channel, delivery_date |
| order_items | 35,166 | a product line in an order | order_item_id (PK), order_id (FK), product_id (FK), quantity, unit_price (price at time of sale), discount_pct |
| payments | 19,018 | a payment record | payment_id, order_id (FK), payment_date, payment_method, payment_status, amount |
| locations | 38 | a city | location_id (PK), city, state, region |

The raw files contain deliberate quality problems, so a column marked as a key should be tested, not trusted.

## 2. Relationships

```mermaid
erDiagram
    LOCATIONS ||--o{ CUSTOMERS : "home of"
    LOCATIONS ||--o{ ORDERS : "ships to"
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : "sold as"
    ORDERS ||--|| PAYMENTS : "paid by"
```

## 3. Business problem
Management can see that sales are happening but cannot say what is driving growth, how much of it is profitable, which customers are being lost, or where to invest next. The analysis must turn transaction data into decisions on products, discounts, customer retention and regional expansion.

## 4. Stakeholders

| Stakeholder | Decision they make |
|---|---|
| CEO / Management | Where to invest for growth |
| Sales Head | Targets, seasonal planning, channels |
| Category Managers | Which products to promote, reprice or drop |
| Marketing Head | Acquisition budget and retention campaigns |
| Operations Head | Delivery, cancellations, returns |
| Finance | Margin, discount control, payment reconciliation |

## 5. Objectives
1. Measure revenue and profit growth and explain its drivers.
2. Improve gross margin through better product mix and discounting.
3. Raise the repeat purchase rate.
4. Identify high-value and at-risk customers.
5. Reduce revenue lost to cancellations and returns.
6. Prioritise regions for expansion.

## 6. Business questions
1. How have revenue, orders and AOV changed by month and year?
2. How much of growth comes from more orders versus larger orders?
3. How strong is the festive season (Oct-Nov), and what does it do to margin?
4. Which categories earn the most revenue, and which earn the most profit?
5. Which 10 products lead by revenue and by profit?
6. Which products are slow-moving or loss-making?
7. How do discount levels relate to quantity sold and margin?
8. What share of customers buy again, and how quickly?
9. Which acquisition channels bring customers who stay?
10. How does retention differ across monthly cohorts?
11. Which customer segments are most valuable, and which are slipping away?
12. Which regions are growing fastest, and which are underserved?
13. What drives cancellations and returns (payment method, region, category)?
14. Do payment records reconcile with order values?

## 7. KPIs

**Revenue rule:** count only orders with status `Delivered`. Gross sales for all placed orders can be reported separately.

| KPI | Formula |
|---|---|
| Net Revenue | SUM(quantity × unit_price × (1 − discount_pct/100)) |
| Gross Profit | Net Revenue − SUM(quantity × cost_price) |
| Gross Margin % | Gross Profit / Net Revenue × 100 |
| Total Orders | COUNT(DISTINCT order_id), delivered |
| Total Customers | COUNT(DISTINCT customer_id) with a delivered order |
| AOV | Net Revenue / Total Orders |
| Revenue Growth % (MoM or YoY) | (Current − Previous) / Previous × 100 |
| Repeat Purchase Rate | Customers with 2+ delivered orders / Total Customers × 100 |
| Purchase Frequency | Total Orders / Total Customers |
| Cancellation Rate | Cancelled orders / All orders × 100 |
| Return Rate | Returned orders / (Delivered + Returned) × 100 |
| Discount Rate | Total discount value / Sales before discount × 100 |
| Cohort Retention (month n) | Cohort customers ordering in month n / Cohort size × 100 |

**Note:** 2026 has 11 months, so compare it with January to November of earlier years.
