SELECT
    order_id,
    ship_date::date AS ship_date,
    delivery_date::date AS delivery_date,
    shipping_fee

FROM shipments