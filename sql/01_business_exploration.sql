-- 1. Overall Business Performance

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(price), 2) AS total_gmv,
    ROUND(SUM(freight_value), 2) AS total_freight,
    ROUND(SUM(price + freight_value), 2) AS total_sales_including_freight,
    ROUND(AVG(price), 2) AS average_item_price,
    ROUND(AVG(freight_value), 2) AS average_item_freight
FROM order_items;


-- 2. Monthly Sales Trend

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp)::DATE AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS monthly_gmv,
    ROUND(AVG(oi.price), 2) AS average_item_price

FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id

GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)

ORDER BY sales_month;


-- 3. Product Category Performance

SELECT
    COALESCE(
        ct.product_category_name_english,
        p.product_category_name,
        'Unknown'
    ) AS product_category,

    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_gmv,
    ROUND(AVG(oi.price), 2) AS average_item_price

FROM order_items oi

INNER JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name

GROUP BY
    COALESCE(
        ct.product_category_name_english,
        p.product_category_name,
        'Unknown'
    )

ORDER BY total_gmv DESC

LIMIT 15;


-- 4. Category Revenue Contribution

WITH category_sales AS (
    SELECT
        COALESCE(
            ct.product_category_name_english,
            p.product_category_name,
            'Unknown'
        ) AS product_category,

        SUM(oi.price) AS category_gmv

    FROM order_items oi

    JOIN products p
        ON oi.product_id = p.product_id

    LEFT JOIN category_translation ct
        ON p.product_category_name = ct.product_category_name

    GROUP BY 1
)

SELECT
    product_category,
    ROUND(category_gmv, 2) AS category_gmv,

    ROUND(
        category_gmv * 100.0 /
        SUM(category_gmv) OVER (),
        2
    ) AS revenue_contribution_pct,

    ROUND(
        SUM(category_gmv) OVER (
            ORDER BY category_gmv DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) * 100.0 /
        SUM(category_gmv) OVER (),
        2
    ) AS cumulative_revenue_pct

FROM category_sales

ORDER BY category_gmv DESC;


-- 5. Customer State Performance

SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_gmv,
    ROUND(AVG(oi.price), 2) AS average_item_price

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

JOIN order_items oi
    ON o.order_id = oi.order_id

GROUP BY c.customer_state

ORDER BY total_gmv DESC;


-- 6. Order Status Distribution

SELECT
    order_status,
    COUNT(*) AS total_orders,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS order_percentage

FROM orders

GROUP BY order_status

ORDER BY total_orders DESC;


-- 7. Payment Method Analysis

SELECT
    payment_type,
    COUNT(*) AS total_payment_records,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS average_payment_value,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS payment_record_percentage
FROM order_payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;




-- 8. Delivery Performance Analysis

SELECT
    CASE
        WHEN order_delivered_customer_date <= order_estimated_delivery_date
            THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,

    COUNT(*) AS total_orders,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS order_percentage,

    ROUND(
        AVG(
            EXTRACT(
                EPOCH FROM (
                    order_delivered_customer_date - order_purchase_timestamp
                )
            ) / 86400
        ),
        2
    ) AS average_delivery_days

FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL

GROUP BY 1
ORDER BY total_orders DESC;



-- 9. Customer Review Analysis

SELECT
    review_score,
    COUNT(*) AS total_reviews,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS review_percentage

FROM order_reviews
GROUP BY review_score
ORDER BY review_score;

-- 10. Delivery Performance vs Customer Satisfaction

WITH delivery_status AS (
    SELECT
        order_id,
        CASE
            WHEN order_delivered_customer_date <= order_estimated_delivery_date
                THEN 'On Time'
            ELSE 'Late'
        END AS delivery_status
    FROM orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
      AND order_estimated_delivery_date IS NOT NULL
),

order_review_scores AS (
    SELECT
        order_id,
        AVG(review_score) AS average_review_score
    FROM order_reviews
    GROUP BY order_id
)

SELECT
    d.delivery_status,
    COUNT(*) AS total_orders,
    ROUND(AVG(r.average_review_score), 2) AS average_review_score,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS order_percentage
FROM delivery_status d
JOIN order_review_scores r
    ON d.order_id = r.order_id
GROUP BY d.delivery_status
ORDER BY average_review_score DESC;


-- 11. Seller Performance Analysis

SELECT
    s.seller_id,
    s.seller_state,

    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items_sold,

    ROUND(SUM(oi.price), 2) AS total_gmv,

    ROUND(AVG(oi.price), 2) AS average_item_price

FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id

GROUP BY
    s.seller_id,
    s.seller_state

ORDER BY total_gmv DESC

LIMIT 15;



-- 12. Seller State Performance

SELECT
    s.seller_state,

    COUNT(DISTINCT s.seller_id) AS total_sellers,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items_sold,

    ROUND(SUM(oi.price), 2) AS total_gmv,

    ROUND(AVG(oi.price), 2) AS average_item_price

FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id

GROUP BY s.seller_state

ORDER BY total_gmv DESC;


-- 13. Freight Cost Analysis by Customer State

SELECT
    c.customer_state,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(SUM(oi.price), 2) AS total_gmv,

    ROUND(SUM(oi.freight_value), 2) AS total_freight,

    ROUND(AVG(oi.freight_value), 2) AS average_freight_per_item,

    ROUND(
        SUM(oi.freight_value) * 100.0 /
        NULLIF(SUM(oi.price), 0),
        2
    ) AS freight_to_gmv_percentage

FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id

GROUP BY c.customer_state

ORDER BY average_freight_per_item DESC;


-- 14. Monthly Cancellation Analysis

SELECT
    DATE_TRUNC('month', order_purchase_timestamp)::DATE AS order_month,

    COUNT(*) AS total_orders,

    COUNT(*) FILTER (
        WHERE order_status = 'canceled'
    ) AS canceled_orders,

    ROUND(
        COUNT(*) FILTER (
            WHERE order_status = 'canceled'
        ) * 100.0 / COUNT(*),
        2
    ) AS cancellation_percentage

FROM orders

GROUP BY 1

ORDER BY order_month;


-- 15. Product Performance Analysis

SELECT
    oi.product_id,

    COALESCE(
        ct.product_category_name_english,
        p.product_category_name,
        'Unknown'
    ) AS product_category,

    COUNT(DISTINCT oi.order_id) AS total_orders,

    COUNT(*) AS total_items_sold,

    ROUND(SUM(oi.price), 2) AS total_gmv,

    ROUND(AVG(oi.price), 2) AS average_item_price

FROM order_items oi

JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name

GROUP BY
    oi.product_id,
    product_category

ORDER BY total_gmv DESC

LIMIT 15;


-- 16. Best-Selling Products by Quantity

SELECT
    oi.product_id,

    COALESCE(
        ct.product_category_name_english,
        p.product_category_name,
        'Unknown'
    ) AS product_category,

    COUNT(*) AS total_items_sold,

    COUNT(DISTINCT oi.order_id) AS total_orders,

    ROUND(SUM(oi.price), 2) AS total_gmv,

    ROUND(AVG(oi.price), 2) AS average_item_price

FROM order_items oi

JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name

GROUP BY
    oi.product_id,
    product_category

ORDER BY total_items_sold DESC

LIMIT 15;


-- 17. Average Order Value Analysis

WITH order_values AS (
    SELECT
        order_id,
        SUM(price) AS order_value,
        COUNT(*) AS total_items
    FROM order_items
    GROUP BY order_id
)

SELECT
    COUNT(*) AS total_orders,

    ROUND(SUM(order_value), 2) AS total_gmv,

    ROUND(AVG(order_value), 2) AS average_order_value,

    ROUND(AVG(total_items), 2) AS average_items_per_order,

    ROUND(MIN(order_value), 2) AS minimum_order_value,

    ROUND(MAX(order_value), 2) AS maximum_order_value

FROM order_values;

-- 18. Customer Purchase Frequency

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.price) AS total_spent
    FROM customers c

    JOIN orders o
        ON c.customer_id = o.customer_id

    JOIN order_items oi
        ON o.order_id = oi.order_id

    GROUP BY c.customer_unique_id
)

SELECT
    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE total_orders = 1
    ) AS one_time_customers,

    COUNT(*) FILTER (
        WHERE total_orders > 1
    ) AS repeat_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE total_orders > 1
        ) / COUNT(*),
        2
    ) AS repeat_customer_percentage,

    ROUND(AVG(total_orders), 2) AS average_orders_per_customer,

    ROUND(AVG(total_spent), 2) AS average_customer_spending

FROM customer_orders;

-- 19. Customer Segmentation by Purchase Frequency

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.price) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_unique_id
),

customer_segments AS (
    SELECT
        customer_unique_id,
        total_orders,
        total_spent,

        CASE
            WHEN total_orders = 1 THEN 'One-time'
            WHEN total_orders BETWEEN 2 AND 3 THEN 'Occasional'
            ELSE 'Frequent'
        END AS customer_segment

    FROM customer_orders
)

SELECT
    customer_segment,

    COUNT(*) AS total_customers,

    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage,

    ROUND(AVG(total_spent), 2) AS average_customer_spending,

    ROUND(AVG(total_orders), 2) AS average_orders_per_customer,

    ROUND(SUM(total_spent), 2) AS total_gmv

FROM customer_segments

GROUP BY customer_segment

ORDER BY
    CASE customer_segment
        WHEN 'One-time' THEN 1
        WHEN 'Occasional' THEN 2
        WHEN 'Frequent' THEN 3
    END;


-- 20. Monthly New vs Returning Customers

WITH customer_order_history AS (
    SELECT
        c.customer_unique_id,
        o.order_id,
        o.order_purchase_timestamp,

        ROW_NUMBER() OVER (
            PARTITION BY c.customer_unique_id
            ORDER BY o.order_purchase_timestamp, o.order_id
        ) AS purchase_number

    FROM customers c

    JOIN orders o
        ON c.customer_id = o.customer_id

    WHERE o.order_status <> 'canceled'
),

monthly_customers AS (
    SELECT
        DATE_TRUNC('month', order_purchase_timestamp)::DATE AS purchase_month,

        COUNT(*) FILTER (
            WHERE purchase_number = 1
        ) AS new_customers,

        COUNT(*) FILTER (
            WHERE purchase_number > 1
        ) AS returning_customer_orders

    FROM customer_order_history

    GROUP BY purchase_month
)

SELECT
    purchase_month,
    new_customers,
    returning_customer_orders,

    new_customers + returning_customer_orders AS total_orders

FROM monthly_customers

ORDER BY purchase_month;