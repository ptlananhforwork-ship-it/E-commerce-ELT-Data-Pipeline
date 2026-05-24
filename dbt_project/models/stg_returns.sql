SELECT
    return_id,
    order_id,
    product_id,
    return_date::date AS return_date,
    LOWER(return_reason) AS return_reason,
    return_quantity,
    refund_amount

FROM returns