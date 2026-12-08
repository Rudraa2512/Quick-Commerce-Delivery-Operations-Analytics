CREATE DATABASE quick_commerce;
USE quick_commerce;

SELECT DATABASE();
SHOW TABLES;

SELECT *
FROM orders
LIMIT 10;

SELECT order_id, COUNT(*) AS occurrences
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(*) - COUNT(DISTINCT order_id) AS duplicate_records
FROM orders;

SELECT *
FROM orders
WHERE order_total IS NULL;

SELECT COUNT(*) AS negative_values
FROM orders
WHERE order_total < 0;

SELECT *
FROM orders
WHERE order_total = 0;

DESCRIBE orders;

SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(order_id) AS missing_order_id,
    COUNT(*) - COUNT(customer_id) AS missing_customer_id,
    COUNT(*) - COUNT(order_date) AS missing_order_date,
    COUNT(*) - COUNT(promised_delivery_time) AS missing_promised_time,
    COUNT(*) - COUNT(actual_delivery_time) AS missing_actual_time,
    COUNT(*) - COUNT(delivery_status) AS missing_status,
    COUNT(*) - COUNT(order_total) AS missing_order_total,
    COUNT(*) - COUNT(payment_method) AS missing_payment_method,
    COUNT(*) - COUNT(delivery_partner_id) AS missing_partner_id,
    COUNT(*) - COUNT(store_id) AS missing_store_id
FROM orders;

SELECT
    SUM(CASE WHEN TRIM(order_date) = '' 
        THEN 1 ELSE 0 END) AS empty_order_date,

    SUM(CASE WHEN TRIM(delivery_status) = '' 
        THEN 1 ELSE 0 END) AS empty_status,

    SUM(CASE WHEN TRIM(promised_delivery_time) = '' 
        THEN 1 ELSE 0 END) AS empty_promised_time,

    SUM(CASE WHEN TRIM(actual_delivery_time) = '' 
        THEN 1 ELSE 0 END) AS empty_actual_time,

    SUM(CASE WHEN TRIM(payment_method) = '' 
        THEN 1 ELSE 0 END) AS empty_payment_method
FROM orders;

SELECT
    COUNT(*) AS total_orders,
    MIN(order_total) AS minimum_order,
    MAX(order_total) AS maximum_order,
    ROUND(AVG(order_total), 2) AS average_order,
    SUM(CASE WHEN order_total < 0 
        THEN 1 ELSE 0 END) AS negative_values,
    SUM(CASE WHEN order_total = 0 
        THEN 1 ELSE 0 END) AS zero_values
FROM orders;

SELECT
    delivery_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY delivery_status
ORDER BY total_orders DESC;

SELECT
    order_id,
    order_date,
    promised_delivery_time,
    actual_delivery_time
FROM orders
LIMIT 10;








SELECT COUNT(order_id) AS total_orders
FROM orders;

SELECT
    ROUND(SUM(order_total), 2) AS total_sales
FROM orders;

SELECT
    ROUND(AVG(order_total), 2) AS AOV
FROM orders;

SELECT
    COUNT(*) AS total_orders,

    SUM(
        CASE
            WHEN delivery_status = 'On Time'
            THEN 1
            ELSE 0
        END
    ) AS on_time_orders,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN delivery_status = 'On Time'
                THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS on_time_percentage

FROM orders;


(SELECT COUNT(*) FROM orders);

SELECT
    COUNT(*) AS total_orders,

    SUM(
        CASE
            WHEN CAST(actual_delivery_time AS DATETIME)
                 < CAST(order_date AS DATETIME)
            THEN 1 ELSE 0
        END
    ) AS invalid_actual_times,

    SUM(
        CASE
            WHEN CAST(promised_delivery_time AS DATETIME)
                 < CAST(order_date AS DATETIME)
            THEN 1 ELSE 0
        END
    ) AS invalid_promised_times

FROM orders;

SELECT
    order_id,
    order_date,
    actual_delivery_time,

    TIMESTAMPDIFF(
        MINUTE,
        CAST(order_date AS DATETIME),
        CAST(actual_delivery_time AS DATETIME)
    ) AS delivery_duration

FROM orders
LIMIT 10;


SELECT
    order_id,

    TIMESTAMPDIFF(
        MINUTE,
        CAST(order_date AS DATETIME),
        CAST(promised_delivery_time AS DATETIME)
    ) AS promised_duration,

    TIMESTAMPDIFF(
        MINUTE,
        CAST(order_date AS DATETIME),
        CAST(actual_delivery_time AS DATETIME)
    ) AS actual_duration,

    TIMESTAMPDIFF(
        MINUTE,
        CAST(promised_delivery_time AS DATETIME),
        CAST(actual_delivery_time AS DATETIME)
    ) AS delay_minutes,

    delivery_status

FROM orders
LIMIT 10;

SELECT
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                SECOND,
                CAST(order_date AS DATETIME),
                CAST(actual_delivery_time AS DATETIME)
            )
        ) / 60.0,
        2
    ) AS average_delivery_minutes
FROM orders
WHERE CAST(actual_delivery_time AS DATETIME)
      >= CAST(order_date AS DATETIME);
      
      
      
      SELECT
    delivery_status,
    COUNT(*) AS total_orders,

    MIN(
        TIMESTAMPDIFF(
            MINUTE,
            promised_delivery_time,
            actual_delivery_time
        )
    ) AS minimum_delay,

    MAX(
        TIMESTAMPDIFF(
            MINUTE,
            promised_delivery_time,
            actual_delivery_time
        )
    ) AS maximum_delay

FROM orders
GROUP BY delivery_status;

SELECT
    COUNT(*) AS total_orders,

    SUM(
        CASE
            WHEN CAST(actual_delivery_time AS DATETIME)
                 < CAST(order_date AS DATETIME)
            THEN 1 ELSE 0
        END
    ) AS invalid_actual_times,

    SUM(
        CASE
            WHEN CAST(promised_delivery_time AS DATETIME)
                 < CAST(order_date AS DATETIME)
            THEN 1 ELSE 0
        END
    ) AS invalid_promised_times,

    SUM(
        CASE
            WHEN CAST(order_date AS DATETIME) IS NULL
              OR CAST(actual_delivery_time AS DATETIME) IS NULL
              OR CAST(promised_delivery_time AS DATETIME) IS NULL
            THEN 1 ELSE 0
        END
    ) AS missing_or_invalid_timestamps

FROM orders;


SELECT
    COUNT(*) AS total_orders,

    SUM(
        CASE
            WHEN CAST(actual_delivery_time AS DATETIME)
                 <= CAST(promised_delivery_time AS DATETIME)
            THEN 1
            ELSE 0
        END
    ) AS strict_on_time_orders,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN CAST(actual_delivery_time AS DATETIME)
                     <= CAST(promised_delivery_time AS DATETIME)
                THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS strict_on_time_percentage

FROM orders;

SELECT
    HOUR(CAST(order_date AS DATETIME)) AS order_hour,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_hour
ORDER BY total_orders DESC;


SELECT
    HOUR(CAST(order_date AS DATETIME)) AS order_hour,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(
            TIMESTAMPDIFF(
                SECOND,
                order_date,
                actual_delivery_time
            )
        ) / 60.0,
        2
    ) AS avg_delivery_minutes,

    SUM(
        CASE
            WHEN delivery_status = 'On Time'
            THEN 0
            ELSE 1
        END
    ) AS delayed_orders,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN delivery_status = 'On Time'
                THEN 0
                ELSE 1
            END
        ) / COUNT(*),
        2
    ) AS delay_percentage

FROM orders
GROUP BY order_hour
ORDER BY total_orders DESC;

SELECT
    store_id,

    COUNT(*) AS total_orders,

    ROUND(SUM(order_total), 2) AS total_sales,

    ROUND(AVG(order_total), 2) AS average_order_value,

    ROUND(
        AVG(
            TIMESTAMPDIFF(
                SECOND,
                order_date,
                actual_delivery_time
            )
        ) / 60.0,
        2
    ) AS avg_delivery_minutes,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN delivery_status = 'On Time'
                THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS on_time_percentage

FROM orders
GROUP BY store_id
ORDER BY total_orders DESC;

DESCRIBE delivery_performance;

DESCRIBE inventory;

DESCRIBE customers;

SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT store_id) AS unique_stores,
    ROUND(
        COUNT(*) / NULLIF(COUNT(DISTINCT store_id), 0),
        2
    ) AS average_orders_per_store
FROM orders;

SELECT
    store_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY store_id
HAVING COUNT(*) > 1
ORDER BY total_orders DESC;

SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT delivery_partner_id) AS unique_partners,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM orders;

WITH hourly_performance AS
(
    SELECT
        HOUR(CAST(order_date AS DATETIME)) AS order_hour,

        COUNT(*) AS total_orders,

        SUM(
            CASE
                WHEN delivery_status IN
                ('Slightly Delayed', 'Significantly Delayed')
                THEN 1
                ELSE 0
            END
        ) AS delayed_orders

    FROM orders
    GROUP BY order_hour
)

SELECT
    order_hour,
    total_orders,
    delayed_orders,

    ROUND(
        delayed_orders * 100.0 / total_orders,
        2
    ) AS delay_percentage

FROM hourly_performance

WHERE delayed_orders * 1.0 / total_orders >
(
    SELECT
        AVG(
            CASE
                WHEN delivery_status IN
                ('Slightly Delayed', 'Significantly Delayed')
                THEN 1
                ELSE 0
            END
        )
    FROM orders
)

ORDER BY delay_percentage DESC;

WITH hourly_orders AS
(
    SELECT
        HOUR(CAST(order_date AS DATETIME)) AS order_hour,

        COUNT(*) AS total_orders

    FROM orders
    GROUP BY order_hour
)

SELECT
    order_hour,
    total_orders,

    RANK() OVER (
        ORDER BY total_orders DESC
    ) AS demand_rank,

    DENSE_RANK() OVER (
        ORDER BY total_orders DESC
    ) AS dense_demand_rank,

    ROW_NUMBER() OVER (
        ORDER BY total_orders DESC, order_hour
    ) AS row_num

FROM hourly_orders

ORDER BY total_orders DESC, order_hour;

WITH hourly_orders AS
(
    SELECT
        HOUR(CAST(order_date AS DATETIME)) AS order_hour,

        COUNT(*) AS total_orders

    FROM orders
    GROUP BY order_hour
)

SELECT
    order_hour,

    total_orders,

    SUM(total_orders) OVER () AS overall_orders,

    ROUND(
        total_orders * 100.0 /
        SUM(total_orders) OVER (),
        2
    ) AS demand_contribution

FROM hourly_orders

ORDER BY total_orders DESC;


DESCRIBE delivery_performance;

DESCRIBE inventory;

DESCRIBE customers;

DESCRIBE products;

DESCRIBE order_items;

DESCRIBE customer_feedback;








SELECT
    'orders' AS table_name,
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_ids
FROM orders

UNION ALL

SELECT
    'delivery_performance',
    COUNT(*),
    COUNT(DISTINCT order_id)
FROM delivery_performance

UNION ALL

SELECT
    'customers',
    COUNT(*),
    COUNT(DISTINCT customer_id)
FROM customers

UNION ALL

SELECT
    'customer_feedback',
    COUNT(*),
    COUNT(DISTINCT order_id)
FROM customer_feedback;

SELECT
    COUNT(*) AS total_orders,

    SUM(
        CASE WHEN EXISTS (
            SELECT 1
            FROM delivery_performance AS d
            WHERE d.order_id = o.order_id
        )
        THEN 1 ELSE 0 END
    ) AS matched_delivery_orders,

    SUM(
        CASE WHEN EXISTS (
            SELECT 1
            FROM customers AS c
            WHERE c.customer_id = o.customer_id
        )
        THEN 1 ELSE 0 END
    ) AS matched_customer_orders,

    SUM(
        CASE WHEN EXISTS (
            SELECT 1
            FROM customer_feedback AS f
            WHERE f.order_id = o.order_id
        )
        THEN 1 ELSE 0 END
    ) AS matched_feedback_orders

FROM orders AS o;


SELECT
    o.order_id,
    o.order_total,
    o.delivery_status,
    d.delivery_time_minutes,
    d.distance_km,
    d.reasons_if_delayed

FROM orders AS o

INNER JOIN delivery_performance AS d
    ON o.order_id = d.order_id

LIMIT 10;


SELECT
    COUNT(*) AS joined_records,
    COUNT(DISTINCT o.order_id) AS unique_orders,
    ROUND(SUM(o.order_total), 2) AS total_sales

FROM orders AS o

INNER JOIN delivery_performance AS d
    ON o.order_id = d.order_id;
    
    
    SELECT
    COALESCE(
        NULLIF(TRIM(d.reasons_if_delayed), ''),
        'Unknown'
    ) AS delay_reason,

    COUNT(*) AS delayed_orders

FROM orders AS o

INNER JOIN delivery_performance AS d
    ON o.order_id = d.order_id

WHERE o.delivery_status IN
(
    'Slightly Delayed',
    'Significantly Delayed'
)

GROUP BY delay_reason

ORDER BY delayed_orders DESC;

SELECT
    COUNT(*) AS total_records,

    MIN(distance_km) AS minimum_distance,

    MAX(distance_km) AS maximum_distance,

    ROUND(AVG(distance_km), 2) AS average_distance,

    SUM(
        CASE WHEN distance_km IS NULL
        THEN 1 ELSE 0 END
    ) AS missing_distances,

    SUM(
        CASE WHEN distance_km < 0
        THEN 1 ELSE 0 END
    ) AS negative_distances

FROM delivery_performance;


SELECT
    order_id,
    distance_km,

    CASE
        WHEN distance_km IS NULL
            OR distance_km < 0
            THEN 'Unknown'

        WHEN distance_km <= 1
            THEN '0-1 km'

        WHEN distance_km <= 2
            THEN '1-2 km'

        WHEN distance_km <= 3
            THEN '2-3 km'

        WHEN distance_km <= 5
            THEN '3-5 km'

        ELSE 'Above 5 km'

    END AS distance_category

FROM delivery_performance

LIMIT 20;

WITH distance_analysis AS
(
    SELECT
        o.order_id,
        o.delivery_status,

        TIMESTAMPDIFF(
            SECOND,
            o.order_date,
            o.actual_delivery_time
        ) / 60.0 AS delivery_minutes,

        CASE
            WHEN d.distance_km IS NULL
                OR d.distance_km < 0
                THEN 'Unknown'
            WHEN d.distance_km <= 1
                THEN '0-1 km'
            WHEN d.distance_km <= 2
                THEN '1-2 km'
            WHEN d.distance_km <= 3
                THEN '2-3 km'
            WHEN d.distance_km <= 5
                THEN '3-5 km'
            ELSE 'Above 5 km'
        END AS distance_category

    FROM orders AS o

    INNER JOIN delivery_performance AS d
        ON o.order_id = d.order_id
)

SELECT
    distance_category,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(delivery_minutes), 2
    ) AS avg_delivery_time,

    ROUND(
        100.0 * AVG(
            CASE
                WHEN delivery_status = 'On Time'
                THEN 1
                ELSE 0
            END
        ), 2
    ) AS on_time_percentage

FROM distance_analysis

GROUP BY distance_category

ORDER BY avg_delivery_time DESC;

SELECT
    c.area,

    COUNT(*) AS total_orders,

    ROUND(
        SUM(o.order_total), 2
    ) AS total_sales,

    ROUND(
        AVG(o.order_total), 2
    ) AS average_order_value,

    ROUND(
        AVG(
            TIMESTAMPDIFF(
                SECOND,
                o.order_date,
                o.actual_delivery_time
            )
        ) / 60.0, 2
    ) AS avg_delivery_time,

    ROUND(
        100.0 * AVG(
            CASE
                WHEN o.delivery_status = 'On Time'
                THEN 1
                ELSE 0
            END
        ), 2
    ) AS on_time_percentage

FROM orders AS o

INNER JOIN customers AS c
    ON o.customer_id = c.customer_id

GROUP BY c.area

HAVING COUNT(*) >= 10

ORDER BY total_orders DESC;

SELECT
    COUNT(*) AS inventory_records,

    SUM(stock_received) AS total_stock_received,

    SUM(damaged_stock) AS total_damaged_stock,

    ROUND(
        100.0 * SUM(damaged_stock) /
        NULLIF(SUM(stock_received), 0),
        2
    ) AS damage_percentage

FROM inventory;

SELECT
    product_id,

    SUM(stock_received) AS total_received,

    SUM(damaged_stock) AS total_damaged,

    ROUND(
        100.0 * SUM(damaged_stock) /
        NULLIF(SUM(stock_received), 0),
        2
    ) AS damage_percentage

FROM inventory

GROUP BY product_id

HAVING SUM(stock_received) > 0

ORDER BY damage_percentage DESC

LIMIT 10;

SELECT
    COUNT(*) AS total_records,

    SUM(
        CASE
            WHEN d.delivery_time_minutes =
            TIMESTAMPDIFF(
                SECOND,
                o.promised_delivery_time,
                o.actual_delivery_time
            ) / 60.0
            THEN 1
            ELSE 0
        END
    ) AS matches_delay,

    SUM(
        CASE
            WHEN d.delivery_time_minutes =
            TIMESTAMPDIFF(
                SECOND,
                o.order_date,
                o.actual_delivery_time
            ) / 60.0
            THEN 1
            ELSE 0
        END
    ) AS matches_actual_duration

FROM orders AS o

INNER JOIN delivery_performance AS d
    ON o.order_id = d.order_id;
    
    SELECT
    COUNT(*) AS total_records,

    SUM(
        NOT (o.delivery_status <=> d.delivery_status)
    ) AS status_mismatches,

    SUM(
        NOT (o.delivery_partner_id <=> d.delivery_partner_id)
    ) AS partner_mismatches,

    SUM(
        NOT (o.promised_delivery_time <=> d.promised_time)
    ) AS promised_time_mismatches,

    SUM(
        NOT (o.actual_delivery_time <=> d.actual_time)
    ) AS actual_time_mismatches

FROM orders AS o

INNER JOIN delivery_performance AS d
    ON o.order_id = d.order_id;
    
    SELECT
    COUNT(*) AS total_records,

    COUNT(*) - COUNT(product_id)
        AS missing_product_ids,

    COUNT(*) - COUNT(stock_received)
        AS missing_received_stock,

    COUNT(*) - COUNT(damaged_stock)
        AS missing_damaged_stock,

    SUM(
        CASE WHEN stock_received < 0
        THEN 1 ELSE 0 END
    ) AS negative_received,

    SUM(
        CASE WHEN damaged_stock < 0
        THEN 1 ELSE 0 END
    ) AS negative_damaged,

    SUM(
        CASE WHEN stock_received = 0
        THEN 1 ELSE 0 END
    ) AS zero_received,

    SUM(
        CASE WHEN damaged_stock > stock_received
        THEN 1 ELSE 0 END
    ) AS damage_exceeds_received

FROM inventory;

SELECT
    product_id,
    date,
    COUNT(*) AS occurrences
FROM inventory
GROUP BY product_id, date
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 20;


WITH product_inventory AS
(
    SELECT
        product_id,
        SUM(stock_received) AS total_received,
        SUM(damaged_stock) AS total_damaged
    FROM inventory
    GROUP BY product_id
)

SELECT
    COUNT(*) AS total_products,

    SUM(
        CASE WHEN total_damaged > total_received
        THEN 1 ELSE 0 END
    ) AS anomalous_products,

    ROUND(
        100.0 * SUM(
            CASE WHEN total_damaged > total_received
            THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS anomalous_product_percentage

FROM product_inventory;


SELECT
    rating,
    COUNT(*) AS total_feedback
FROM customer_feedback
GROUP BY rating
ORDER BY rating;


SELECT
    o.delivery_status,

    COUNT(*) AS total_orders,

    COUNT(f.rating) AS rated_orders,

    ROUND(AVG(f.rating), 2) AS average_rating

FROM orders AS o

INNER JOIN customer_feedback AS f
    ON o.order_id = f.order_id

WHERE f.rating BETWEEN 1 AND 5

GROUP BY o.delivery_status

ORDER BY average_rating DESC;

SELECT
    feedback_category,
    sentiment,
    COUNT(*) AS total_feedback,
    ROUND(AVG(rating), 2) AS average_rating
FROM customer_feedback
GROUP BY feedback_category, sentiment
ORDER BY total_feedback DESC;

SELECT
    sentiment,
    COUNT(*) AS total_feedback
FROM customer_feedback
GROUP BY sentiment;

SELECT
    o.delivery_status,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(f.rating), 2
    ) AS average_rating,

    SUM(
        CASE
            WHEN f.sentiment = 'Negative'
            THEN 1 ELSE 0
        END
    ) AS negative_feedback,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN f.sentiment = 'Negative'
                THEN 1 ELSE 0
            END
        ) / NULLIF(
            COUNT(
                NULLIF(TRIM(f.sentiment), '')
            ), 0
        ),
        2
    ) AS negative_feedback_percentage

FROM orders AS o

INNER JOIN customer_feedback AS f
    ON o.order_id = f.order_id

GROUP BY o.delivery_status;

SELECT
    o.delivery_status,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(f.rating), 2
    ) AS average_rating,

    SUM(
        CASE
            WHEN f.sentiment = 'Negative'
            THEN 1 ELSE 0
        END
    ) AS negative_feedback,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN f.sentiment = 'Negative'
                THEN 1 ELSE 0
            END
        ) / NULLIF(
            COUNT(
                NULLIF(TRIM(f.sentiment), '')
            ), 0
        ),
        2
    ) AS negative_feedback_percentage

FROM orders AS o

INNER JOIN customer_feedback AS f
    ON o.order_id = f.order_id

GROUP BY o.delivery_status;


WITH customer_orders AS
(
    SELECT
        customer_id,
        COUNT(*) AS total_orders
    FROM orders
    GROUP BY customer_id
)

SELECT
    COUNT(*) AS total_customers,

    SUM(
        CASE WHEN total_orders = 1
        THEN 1 ELSE 0 END
    ) AS single_order_customers,

    SUM(
        CASE WHEN total_orders > 1
        THEN 1 ELSE 0 END
    ) AS repeat_customers,

    ROUND(
        100.0 * SUM(
            CASE WHEN total_orders > 1
            THEN 1 ELSE 0 END
        ) / COUNT(*),
        2
    ) AS repeat_customer_rate

FROM customer_orders;


SELECT
    c.customer_segment,

    COUNT(DISTINCT o.customer_id)
        AS unique_customers,

    COUNT(o.order_id)
        AS total_orders,

    ROUND(SUM(o.order_total), 2)
        AS total_sales,

    ROUND(AVG(o.order_total), 2)
        AS average_order_value,

    ROUND(
        COUNT(o.order_id) /
        NULLIF(COUNT(DISTINCT o.customer_id), 0),
        2
    ) AS orders_per_customer

FROM orders AS o

INNER JOIN customers AS c
    ON o.customer_id = c.customer_id

GROUP BY c.customer_segment

ORDER BY total_sales DESC;


SELECT *
FROM products
LIMIT 5;



SELECT
    COUNT(*) AS total_records,

    SUM(
        CASE WHEN d.delivery_time_minutes =
            TIMESTAMPDIFF(
                SECOND,
                o.promised_delivery_time,
                o.actual_delivery_time
            ) / 60.0
        THEN 1 ELSE 0 END
    ) AS matches_delay,

    SUM(
        CASE WHEN d.delivery_time_minutes =
            TIMESTAMPDIFF(
                SECOND,
                o.order_date,
                o.actual_delivery_time
            ) / 60.0
        THEN 1 ELSE 0 END
    ) AS matches_actual_duration

FROM orders AS o

INNER JOIN delivery_performance AS d
    ON o.order_id = d.order_id;
    
    
    SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT product_id) AS unique_products
FROM products;

SELECT
    COUNT(*) AS inventory_records,

    SUM(
        CASE WHEN EXISTS (
            SELECT 1
            FROM products AS p
            WHERE p.product_id = i.product_id
        )
        THEN 1 ELSE 0 END
    ) AS matched_records

FROM inventory AS i;


SELECT
    SUM(CASE WHEN damaged_stock < 0
        THEN 1 ELSE 0 END) AS negative_damage,

    SUM(CASE WHEN stock_received = 0
        THEN 1 ELSE 0 END) AS zero_received,

    SUM(CASE WHEN damaged_stock > stock_received
        THEN 1 ELSE 0 END) AS damage_exceeds_received

FROM inventory;


SELECT
    product_id,
    date,
    COUNT(*) AS occurrences
FROM inventory
GROUP BY product_id, date
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 10;

SELECT
    p.category,

    COUNT(DISTINCT i.product_id)
        AS total_products,

    SUM(i.stock_received)
        AS total_received,

    SUM(i.damaged_stock)
        AS total_damaged,

    ROUND(
        100.0 * SUM(i.damaged_stock) /
        NULLIF(SUM(i.stock_received), 0),
        2
    ) AS damage_ratio

FROM inventory AS i

INNER JOIN products AS p
    ON i.product_id = p.product_id

GROUP BY p.category

ORDER BY damage_ratio DESC;

SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.brand,

    SUM(i.stock_received) AS total_received,

    SUM(i.damaged_stock) AS total_damaged,

    ROUND(
        100.0 * SUM(i.damaged_stock) /
        NULLIF(SUM(i.stock_received), 0),
        2
    ) AS damage_ratio

FROM inventory AS i

INNER JOIN products AS p
    ON i.product_id = p.product_id

GROUP BY
    p.product_id,
    p.product_name,
    p.category,
    p.brand

HAVING SUM(i.damaged_stock) >
       SUM(i.stock_received)

ORDER BY damage_ratio DESC;

WITH shelf_life_analysis AS
(
    SELECT
        i.stock_received,
        i.damaged_stock,

        CASE
            WHEN p.shelf_life_days IS NULL
                 OR p.shelf_life_days <= 0
                THEN 'Unknown'

            WHEN p.shelf_life_days <= 7
                THEN '1-7 Days'

            WHEN p.shelf_life_days <= 30
                THEN '8-30 Days'

            WHEN p.shelf_life_days <= 90
                THEN '31-90 Days'

            ELSE 'Above 90 Days'

        END AS shelf_life_category

    FROM inventory AS i

    INNER JOIN products AS p
        ON i.product_id = p.product_id
)

SELECT
    shelf_life_category,

    COUNT(*) AS inventory_records,

    SUM(stock_received) AS total_received,

    SUM(damaged_stock) AS total_damaged,

    ROUND(
        100.0 * SUM(damaged_stock) /
        NULLIF(SUM(stock_received), 0),
        2
    ) AS damage_ratio

FROM shelf_life_analysis

GROUP BY shelf_life_category

ORDER BY damage_ratio DESC;
SELECT
    COUNT(*) AS total_items,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT product_id) AS unique_products,
    SUM(CASE WHEN order_id IS NULL
        THEN 1 ELSE 0 END) AS missing_order_ids,
    SUM(CASE WHEN product_id IS NULL
        THEN 1 ELSE 0 END) AS missing_product_ids,
    SUM(CASE WHEN quantity IS NULL OR quantity <= 0
        THEN 1 ELSE 0 END) AS invalid_quantity,
    SUM(CASE WHEN unit_price IS NULL OR unit_price <= 0
        THEN 1 ELSE 0 END) AS invalid_price
FROM quick_commerce.order_items;


SELECT
    COUNT(*) AS total_items,
    COUNT(o.order_id) AS matching_orders,
    COUNT(p.product_id) AS matching_products,
    COUNT(*) - COUNT(o.order_id)
        AS unmatched_orders,
    COUNT(*) - COUNT(p.product_id)
        AS unmatched_products
FROM quick_commerce.order_items oi
LEFT JOIN quick_commerce.orders o
    ON oi.order_id = o.order_id
LEFT JOIN quick_commerce.products p
    ON oi.product_id = p.product_id;
    
    
    WITH item_totals AS (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS item_total
    FROM quick_commerce.order_items
    GROUP BY order_id
)
SELECT
    COUNT(*) AS total_orders,
    COUNT(i.order_id) AS orders_with_items,
    COUNT(*) - COUNT(i.order_id) AS orders_without_items,

    SUM(CASE
        WHEN ABS(o.order_total - i.item_total) <= 0.01
        THEN 1 ELSE 0
    END) AS matching_amounts,

    SUM(CASE
        WHEN ABS(o.order_total - i.item_total) > 0.01
        THEN 1 ELSE 0
    END) AS mismatched_amounts,

    ROUND(SUM(o.order_total), 2) AS order_sales,
    ROUND(SUM(i.item_total), 2) AS item_sales

FROM quick_commerce.orders o
LEFT JOIN item_totals i
    ON o.order_id = i.order_id;