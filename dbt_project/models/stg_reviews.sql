SELECT
    review_id,
    order_id,
    product_id,
    customer_id,
    review_date::date AS review_date,
    rating,
    LOWER(review_title) AS review_title

FROM reviews