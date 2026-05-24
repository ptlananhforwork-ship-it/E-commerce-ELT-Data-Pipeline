SELECT
    order_id,
    order_date::date AS order_date,
    customer_id,
    zip,
    LOWER(order_status) AS order_status,
    LOWER(payment_method) AS payment_method,
    LOWER(device_type) AS device_type,
    LOWER(order_source) AS order_source

FROM orders
