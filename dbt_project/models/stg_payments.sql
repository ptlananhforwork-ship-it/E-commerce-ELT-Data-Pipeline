SELECT
    order_id,
    LOWER(payment_method) AS payment_method,
    payment_value,
    installments

FROM payments