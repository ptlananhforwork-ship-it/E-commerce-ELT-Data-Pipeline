SELECT
    product_id,
    LOWER(product_name) AS product_name,
    LOWER(category) AS category,
    LOWER(segment) AS segment,
    UPPER(size) AS size,
    LOWER(color) AS color,
    price,
    cogs

FROM products