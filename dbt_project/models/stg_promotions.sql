SELECT
    promo_id,
    LOWER(promo_name) AS promo_name,
    LOWER(promo_type) AS promo_type,
    discount_value,
    start_date::date AS start_date,
    end_date::date AS end_date,
    LOWER(applicable_category) AS applicable_category,
    LOWER(promo_channel) AS promo_channel,
    stackable_flag,
    min_order_value

FROM promotions