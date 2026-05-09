-- 3
SELECT
    od.id AS order_detail_id,
    o.id AS order_id,
    o.`date` AS order_date,
    c.name AS customer_name,
    p.name AS product_name,
    cat.name AS category_name,
    e.employee_id,
    e.first_name AS employee_first_name,
    e.last_name AS employee_last_name,
    sh.name AS shipper_name,
    s.name AS supplier_name,
    od.quantity
FROM `goit_rdb_hw_03`.`order_details` AS od
INNER JOIN `goit_rdb_hw_03`.`orders` AS o ON od.order_id = o.id
INNER JOIN `goit_rdb_hw_03`.`customers` AS c ON o.customer_id = c.id
INNER JOIN `goit_rdb_hw_03`.`products` AS p ON od.product_id = p.id
INNER JOIN `goit_rdb_hw_03`.`categories` AS cat ON p.category_id = cat.id
INNER JOIN `goit_rdb_hw_03`.`employees` AS e ON o.employee_id = e.employee_id
INNER JOIN `goit_rdb_hw_03`.`shippers` AS sh ON o.shipper_id = sh.id
INNER JOIN `goit_rdb_hw_03`.`suppliers` AS s ON p.supplier_id = s.id;

-- 4.1
SELECT COUNT(*) AS rows_count
FROM `goit_rdb_hw_03`.`order_details` AS od
INNER JOIN `goit_rdb_hw_03`.`orders` AS o ON od.order_id = o.id
INNER JOIN `goit_rdb_hw_03`.`customers` AS c ON o.customer_id = c.id
INNER JOIN `goit_rdb_hw_03`.`products` AS p ON od.product_id = p.id
INNER JOIN `goit_rdb_hw_03`.`categories` AS cat ON p.category_id = cat.id
INNER JOIN `goit_rdb_hw_03`.`employees` AS e ON o.employee_id = e.employee_id
INNER JOIN `goit_rdb_hw_03`.`shippers` AS sh ON o.shipper_id = sh.id
INNER JOIN `goit_rdb_hw_03`.`suppliers` AS s ON p.supplier_id = s.id;

-- 4.2
SELECT COUNT(*) AS rows_count
FROM `goit_rdb_hw_03`.`order_details` AS od
LEFT JOIN `goit_rdb_hw_03`.`orders` AS o ON od.order_id = o.id
LEFT JOIN `goit_rdb_hw_03`.`customers` AS c ON o.customer_id = c.id
LEFT JOIN `goit_rdb_hw_03`.`products` AS p ON od.product_id = p.id
LEFT JOIN `goit_rdb_hw_03`.`categories` AS cat ON p.category_id = cat.id
LEFT JOIN `goit_rdb_hw_03`.`employees` AS e ON o.employee_id = e.employee_id
LEFT JOIN `goit_rdb_hw_03`.`shippers` AS sh ON o.shipper_id = sh.id
LEFT JOIN `goit_rdb_hw_03`.`suppliers` AS s ON p.supplier_id = s.id;

-- 4.3
SELECT
    od.id AS order_detail_id,
    o.id AS order_id,
    o.`date` AS order_date,
    c.name AS customer_name,
    p.name AS product_name,
    cat.name AS category_name,
    e.employee_id,
    e.first_name AS employee_first_name,
    e.last_name AS employee_last_name,
    sh.name AS shipper_name,
    s.name AS supplier_name,
    od.quantity
FROM `goit_rdb_hw_03`.`order_details` AS od
INNER JOIN `goit_rdb_hw_03`.`orders` AS o ON od.order_id = o.id
INNER JOIN `goit_rdb_hw_03`.`customers` AS c ON o.customer_id = c.id
INNER JOIN `goit_rdb_hw_03`.`products` AS p ON od.product_id = p.id
INNER JOIN `goit_rdb_hw_03`.`categories` AS cat ON p.category_id = cat.id
INNER JOIN `goit_rdb_hw_03`.`employees` AS e ON o.employee_id = e.employee_id
INNER JOIN `goit_rdb_hw_03`.`shippers` AS sh ON o.shipper_id = sh.id
INNER JOIN `goit_rdb_hw_03`.`suppliers` AS s ON p.supplier_id = s.id
WHERE o.employee_id > 3 AND o.employee_id <= 10;

-- 4.4
SELECT
    cat.name AS category_name,
    COUNT(*) AS rows_count,
    AVG(od.quantity) AS average_quantity
FROM `goit_rdb_hw_03`.`order_details` AS od
INNER JOIN `goit_rdb_hw_03`.`orders` AS o ON od.order_id = o.id
INNER JOIN `goit_rdb_hw_03`.`products` AS p ON od.product_id = p.id
INNER JOIN `goit_rdb_hw_03`.`categories` AS cat ON p.category_id = cat.id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name;

-- 4.5
SELECT
    cat.name AS category_name,
    COUNT(*) AS rows_count,
    AVG(od.quantity) AS average_quantity
FROM `goit_rdb_hw_03`.`order_details` AS od
INNER JOIN `goit_rdb_hw_03`.`orders` AS o ON od.order_id = o.id
INNER JOIN `goit_rdb_hw_03`.`products` AS p ON od.product_id = p.id
INNER JOIN `goit_rdb_hw_03`.`categories` AS cat ON p.category_id = cat.id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING AVG(od.quantity) > 21;

-- 4.6
SELECT
    cat.name AS category_name,
    COUNT(*) AS rows_count,
    AVG(od.quantity) AS average_quantity
FROM `goit_rdb_hw_03`.`order_details` AS od
INNER JOIN `goit_rdb_hw_03`.`orders` AS o ON od.order_id = o.id
INNER JOIN `goit_rdb_hw_03`.`products` AS p ON od.product_id = p.id
INNER JOIN `goit_rdb_hw_03`.`categories` AS cat ON p.category_id = cat.id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_count DESC;

-- 4.7
SELECT
    cat.name AS category_name,
    COUNT(*) AS rows_count,
    AVG(od.quantity) AS average_quantity
FROM `goit_rdb_hw_03`.`order_details` AS od
INNER JOIN `goit_rdb_hw_03`.`orders` AS o ON od.order_id = o.id
INNER JOIN `goit_rdb_hw_03`.`products` AS p ON od.product_id = p.id
INNER JOIN `goit_rdb_hw_03`.`categories` AS cat ON p.category_id = cat.id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_count DESC
LIMIT 4 OFFSET 1;

