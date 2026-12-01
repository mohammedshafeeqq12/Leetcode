WITH latest_price AS (
    SELECT
        product_id,
        MAX(change_date) AS latest_date
    FROM Products
    WHERE change_date <= '2019-08-16'
    GROUP BY product_id
)

SELECT
    p.product_id,
    p.new_price AS price
FROM Products p
JOIN latest_price lp
    ON p.product_id = lp.product_id
   AND p.change_date = lp.latest_date

UNION

SELECT
    product_id,
    10 AS price
FROM Products
WHERE product_id NOT IN (
    SELECT product_id
    FROM Products
    WHERE change_date <= '2019-08-16'
);