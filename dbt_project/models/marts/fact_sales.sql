SELECT
    oi.order_id,
    o.order_date,
    o.customer_id,

    c.city,
    c.age_group,
    c.gender,

    oi.product_id,
    p.product_name,
    p.category,
    p.segment,

    oi.quantity,
    oi.unit_price,
    oi.discount_amount,

    (oi.quantity * oi.unit_price) AS gross_sales,

    ((oi.quantity * oi.unit_price) - oi.discount_amount) AS net_sales,

    (oi.quantity * p.cogs) AS total_cogs,

    (
        ((oi.quantity * oi.unit_price) - oi.discount_amount)
        - (oi.quantity * p.cogs)
    ) AS gross_profit

FROM stg_order_items oi

LEFT JOIN stg_orders o
    ON oi.order_id = o.order_id

LEFT JOIN stg_products p
    ON oi.product_id = p.product_id

LEFT JOIN stg_customers c
    ON o.customer_id = c.customer_id