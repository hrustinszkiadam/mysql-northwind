-- 1. Listázd minden alkalmazott (employee) nevét és otthoni telefonszámát, név szerinti sorrendben. Figyelj, hogy a név angol névsorrendben szerepeljen!
SELECT CONCAT(e.first_name, ' ', e.last_name) AS full_name, e.home_phone
FROM employees e
ORDER BY e.last_name, e.first_name;

-- 2. Számold ki, hogy az egyes munkakörökben hány alkalmazott szerepel.
SELECT e.job_title, COUNT(*) AS employee_count
FROM employees e
GROUP BY e.job_title;

-- 3. Számold ki, hogy a "NWTB-1" kódú termékből (products, order_details) összesen mennyit adtak el, ill. mennyi volt az össze bevétel ezzel a termékkel kapcsolatban!
SELECT SUM(od.quantity) AS total_quantity_sold, SUM(od.unit_price * od.quantity * (1 - od.discount)) AS total_revenue
FROM order_details od
JOIN products p ON od.product_id = p.id
WHERE p.product_code = 'NWTB-1';

-- 4. Írd ki, hogy melyik ügyfél melyik termékből mennyit rendelt! Csak ez a három oszlop szerepeljen. (a rendeléseket nem kell összevonni)
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer_name, p.product_name, SUM(od.quantity) AS quantity_ordered
FROM order_details od
JOIN orders o ON od.order_id = o.id
JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id
GROUP BY c.id, p.id;

-- 5. Mely ügyfelek azok, akik 2 vagy többször rendeltek? Írd ki rendelések számát is.
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer_name, COUNT(o.id) AS order_count
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id
HAVING COUNT(o.id) >= 2;