SELECT DISTINCT
    order_date AS date_day,

    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    EXTRACT(DAY FROM order_date) AS day,

    TO_CHAR(order_date, 'Month') AS month_name,
    TO_CHAR(order_date, 'Day') AS weekday_name

FROM stg_orders