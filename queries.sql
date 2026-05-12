-- =========================
-- Format invoice dates
-- =========================
SELECT 
    inv_number,
    DATE_FORMAT(inv_date, '%W, %D %M, %Y') AS NewDate
FROM invoice
ORDER BY inv_date ASC;

-- =========================
-- Date difference calculation
-- =========================
SELECT 
    inv_number,
    DATE_FORMAT(inv_date, '%d/%m/%Y') AS NewDate,
    DATEDIFF(inv_date, '2004-02-12') AS date_difference
FROM invoice
ORDER BY date_difference ASC;

-- =========================
-- Create index
-- =========================
CREATE INDEX description_index
ON product(p_descript);

-- View indexes
SHOW INDEX FROM product;

-- =========================
-- Create Customer View
-- =========================
CREATE VIEW Customer_View AS
SELECT 
    cus_code AS CV_CustomerCode,
    CONCAT(cus_fname, ' ', cus_lname) AS CV_Name,
    cus_areacode AS CV_AreaCode,
    cus_phone AS CV_Phone,
    0 AS CV_Balance
FROM customer
ORDER BY CV_Name ASC;

-- =========================
-- Invoice totals view
-- =========================
CREATE VIEW invoice_totals_view AS
SELECT 
    inv_number,
    SUM(line_units * line_price) AS invoice_total
FROM line
GROUP BY inv_number;

-- =========================
-- Invoice + product details
-- =========================
SELECT 
    i.cus_code,
    i.inv_number,
    i.inv_date,
    p.p_descript,
    l.line_units,
    l.line_price
FROM invoice i
JOIN line l ON i.inv_number = l.inv_number
JOIN product p ON l.p_code = p.p_code
ORDER BY i.cus_code, i.inv_number, p.p_descript;

-- =========================
-- UNION example
-- =========================
SELECT 
    cus_code, 
    cus_lname, 
    cus_fname, 
    cus_initial, 
    cus_areacode, 
    cus_phone
FROM customer

UNION

SELECT 
    cus_code, 
    cus_lname, 
    cus_fname, 
    NULL AS cus_initial, 
    NULL AS cus_areacode, 
    NULL AS cus_phone
FROM customer2;

-- =========================
-- Subquery example
-- =========================
SELECT *
FROM customer
WHERE cus_code NOT IN (
    SELECT DISTINCT cus_code FROM invoice
);

-- =========================
-- HAVING clause example
-- =========================
SELECT 
    inv_number,
    SUM(line_units * line_price) AS Total_Sales
FROM line
GROUP BY inv_number
HAVING Total_Sales > 100
ORDER BY Total_Sales ASC;

-- =========================
-- Correlated subquery
-- =========================
SELECT 
    c.*,
    (SELECT COUNT(*) 
     FROM invoice i 
     WHERE i.cus_code = c.cus_code) AS Total_Invoices
FROM customer c
ORDER BY c.cus_code;