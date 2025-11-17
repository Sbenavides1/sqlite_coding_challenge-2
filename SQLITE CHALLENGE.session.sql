-- task 1--
SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spend
FROM customers AS c
JOIN orders AS o
    ON o.customer_id = c.id
JOIN order_items AS oi
    ON oi.order_id = o.id
GROUP BY
    c.id
ORDER BY
    total_spend DESC
LIMIT 5;

-- task 2--
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM products AS p
JOIN order_items AS oi
    ON oi.product_id = p.id
JOIN orders AS o
    ON o.id = oi.order_id
GROUP BY
    p.category
ORDER BY
    revenue DESC;

-- task 3--
SELECT
    e.first_name,
    e.last_name,
    d.name AS department_name,
    e.salary
FROM employees AS e
JOIN departments AS d
    ON d.id = e.department_id
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees AS e2
    WHERE e2.department_id = e.department_id
)
ORDER BY
    department_name,
    e.salary DESC;

-- task 4--
SELECT
    city,
    COUNT(*) AS gold_customer_count
FROM customers
WHERE loyalty_level = 'Gold'
GROUP BY
    city
HAVING
    COUNT(*) >= 2
ORDER BY
    gold_customer_count DESC,
    city ASC;
