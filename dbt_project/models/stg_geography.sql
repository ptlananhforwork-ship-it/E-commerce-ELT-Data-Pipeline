SELECT
    zip,
    LOWER(city) AS city,
    LOWER(region) AS region,
    LOWER(district) AS district

FROM geography