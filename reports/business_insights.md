
# E-commerce & Retail Business Intelligence

## Business Insights Report

**Project:** Brazilian E-commerce (Olist) Business Intelligence
**Dataset period:** 2016–2018
**Tools:** Python, Pandas, PostgreSQL, SQL, Power BI
**Data source:** [Olist Brazilian E-Commerce Dataset — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

---

## 1. Executive Summary

This project analyzes the Olist Brazilian e-commerce dataset to understand sales performance, product demand, customer behavior, payment preferences, seller performance, delivery operations, and customer satisfaction.

The analysis covers approximately 100,000 orders and more than 1.5 million records across nine datasets.

Key findings:

- Total product GMV was approximately **R$13.59 million**.
- Average order value was **R$137.75**.
- Health & Beauty was the highest-GMV product category.
- São Paulo generated approximately **38.28% of customer-side GMV**.
- Approximately **91.89% of eligible delivered orders arrived on or before their estimated delivery date**.
- Late-delivered orders had a substantially lower average review score than on-time orders.
- Only **3.05% of unique customers** made multiple purchases in the analyzed customer population.

## 2. Overall Business Performance

| KPI                     |          Result |
| ----------------------- | --------------: |
| Orders containing items |          98,666 |
| Items sold              |         112,650 |
| Total GMV               | R$13,591,643.70 |
| Total freight value     |  R$2,251,909.54 |
| Average item price      |        R$120.65 |
| Average item freight    |         R$19.99 |
| Average order value     |        R$137.75 |
| Average items per order |            1.14 |

**Insight:** Average order size is relatively small, with approximately 1.14 items per order. Product bundling and cross-selling could be investigated as potential ways to increase average order value.

## 3. Sales and Product Performance

- November 2017 recorded the highest monthly GMV: **R$1,010,271.37**.
- Health & Beauty generated the highest category GMV: **R$1,258,681.34**.
- Watches & Gifts ranked second with **R$1,205,005.68**.
- The top five product categories contributed approximately **39.74% of total GMV**.
- The highest-selling individual product sold 527 units.

**Insight:** Revenue is distributed across several product categories rather than being concentrated in just one category. Product-level demand and category-level revenue should both inform inventory and merchandising decisions.

## 4. Geographic Performance

- São Paulo generated approximately **R$5.20 million in GMV**.
- São Paulo contributed approximately **38.28% of customer-side GMV**.
- São Paulo, Rio de Janeiro, and Minas Gerais together contributed approximately **63.36% of GMV**.
- São Paulo had the lowest freight-to-GMV ratio among customer states at **13.81%**.
- Roraima had the highest ratio at **28.55%**.

**Insight:** The business has a strong geographic concentration in southeastern Brazil. Freight burden varies considerably across customer states, suggesting an opportunity to investigate regional logistics and shipping strategies.

## 5. Order and Delivery Performance

- 96,478 orders were marked delivered, representing **97.02% of all recorded orders**.
- Among eligible delivered orders, **91.89% were delivered on time**.
- The average purchase-to-delivery duration was 10.88 days for on-time orders and 31.52 days for late orders.
- August 2018 recorded 84 canceled orders, the highest monthly cancellation count in the analysis.

**Insight:** Delivery punctuality is an important operational performance measure. The business should investigate the causes of late deliveries and cancellation patterns.

## 6. Payment Preferences

- Credit cards accounted for approximately **73.92% of payment records**.
- Boleto accounted for approximately **19.04%**.
- Vouchers accounted for approximately **5.56%**.
- Debit cards accounted for approximately **1.47%**.

**Insight:** Credit cards dominate payment activity. Payment method performance and transaction failures could be investigated further if more detailed payment data becomes available.

## 7. Customer Satisfaction

- 57.78% of review records received a score of 5.
- 77.07% received scores of 4 or 5.
- 14.69% received scores of 1 or 2.
- On-time delivered orders with reviews had an average score of **4.29/5**.
- Late delivered orders with reviews had an average score of **2.57/5**.

**Insight:** Late delivery is strongly associated with lower customer satisfaction. Improving delivery reliability may be an important customer-experience priority. This relationship does not establish causation.

## 8. Customer Retention and Segmentation

| Segment    | Customers | Customer share | Average spending |
| ---------- | --------: | -------------: | ---------------: |
| One-time   |    92,507 |         96.95% |         R$138.67 |
| Occasional |     2,865 |          3.00% |         R$255.46 |
| Frequent   |        48 |          0.05% |         R$654.03 |

- Repeat customers represented approximately **3.05%** of the analyzed customer population.
- Occasional customers spent more on average than one-time customers.
- Frequent customers had the highest average spending.

**Insight:** Customer retention is a potential growth opportunity. Loyalty programs, personalized recommendations, and post-purchase engagement could be tested to encourage repeat purchases.

## 9. Data Quality and Analytical Limitations

The analysis identified several data-quality and scope considerations:

1. Some product records have missing category and descriptive information.
2. Review IDs are not unique, so review records should not be treated as uniquely identified by `review_id`.
3. Some orders have missing delivery timestamps, often because they were not delivered.
4. The dataset covers a historical period from 2016 to 2018.
5. The dataset does not contain procurement costs, operating expenses, or actual profit margins.
6. Freight values represent recorded customer freight charges, not necessarily the actual cost paid to carriers.
7. Repeat-purchase metrics depend on the observation period and the use of `customer_unique_id`.

**Important:** GMV is the value of products sold, excluding freight. It must not be interpreted as net revenue or profit.

## 10. Recommended Business Investigations

Based on the findings, management could investigate:

- Strategies to increase repeat purchases.
- Product bundling and cross-selling to improve average order value.
- Delivery delays and regional logistics performance.
- Product category and product-level demand.
- Regional shipping cost patterns.
- Customer satisfaction drivers beyond delivery punctuality.
- Seller performance and consistency.

These are investigation opportunities, not proven solutions.

---

## Conclusion

The analysis highlights strong product demand, significant geographic concentration, low observed repeat purchasing, and a meaningful relationship between delivery delays and customer satisfaction.

The project demonstrates how relational data can be cleaned, validated, modeled, and analyzed using Python and PostgreSQL to generate business-relevant insights.

**Next phase:** Python-based exploratory data analysis and visualization, followed by an interactive Power BI dashboard.
