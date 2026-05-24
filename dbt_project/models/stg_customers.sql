SELECT
    customer_id,
    zip,
    LOWER(city) AS city,
    signup_date::date AS signup_date,
    LOWER(gender) AS gender,
    LOWER(age_group) AS age_group,
    LOWER(acquisition_channel) AS acquisition_channel

FROM customers