SELECT 
    t.product_id,
    COALESCE(p.new_price, 10) AS price
FROM (
    SELECT DISTINCT product_id
    FROM Products
) t
LEFT JOIN (
    SELECT
        product_id,
        new_price
    FROM Products
    WHERE (product_id, change_date) IN (
        SELECT
            product_id,
            MAX(change_date)
        FROM Products
        WHERE change_date <= '2019-08-16'
        GROUP BY product_id
    )
) p
ON t.product_id = p.product_id;
