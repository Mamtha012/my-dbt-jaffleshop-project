WITH A AS (
  SELECT
    "ORDER_ID",
    "CUSTOMER_ID",
    "SURNAME",
    "GIVENNAME",
    "FIRST_ORDER_DATE",
    "ORDER_COUNT",
    "TOTAL_LIFETIME_VALUE",
    "ORDER_VALUE_DOLLARS",
    "ORDER_STATUS",
    "PAYMENT_STATUS"
  FROM
    analytics.public.customer_orders
),
b AS (
  SELECT
    "ORDER_ID",
    "CUSTOMER_ID",
    "SURNAME",
    "GIVENNAME",
    "FIRST_ORDER_DATE",
    "ORDER_COUNT",
    "TOTAL_LIFETIME_VALUE",
    "ORDER_VALUE_DOLLARS",
    "ORDER_STATUS",
    "PAYMENT_STATUS"
  FROM
    analytics.public.fct_customer_orders
),
a_intersect_b AS (
  SELECT
    *
  FROM
    A
  INTERSECT
  SELECT
    *
  FROM
    b
),
a_except_b AS (
  SELECT
    *
  FROM
    A
  EXCEPT
  SELECT
    *
  FROM
    b
),
b_except_a AS (
  SELECT
    *
  FROM
    b
  EXCEPT
  SELECT
    *
  FROM
    A
),
all_records AS (
  SELECT
    *,
    TRUE AS in_a,
    TRUE AS in_b
  FROM
    a_intersect_b
  UNION ALL
  SELECT
    *,
    TRUE AS in_a,
    FALSE AS in_b
  FROM
    a_except_b
  UNION ALL
  SELECT
    *,
    FALSE AS in_a,
    TRUE AS in_b
  FROM
    b_except_a
),
summary_stats AS (
  SELECT
    in_a,
    in_b,
    COUNT(*) AS COUNT
  FROM
    all_records
  GROUP BY
    1,
    2
),
FINAL AS (
  SELECT
    *,
    ROUND(100.0 * COUNT / SUM(COUNT) over (), 2) AS percent_of_total
  FROM
    summary_stats
  ORDER BY
    in_a DESC,
    in_b DESC)
  SELECT
    *
  FROM
    FINAL
