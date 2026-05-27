create database Ev_Data;

use Ev_data;

SELECT * FROM ev_sales;

SELECT Category FROM ev_sales;

 SELECT Category, `FY26 Units Sold` FROM ev_sales;

 SELECT * FROM ev_sales
   WHERE `FY26 Units Sold` > 100000;

 SELECT * FROM ev_sales
   WHERE Category = 'Two Wheelers';

 SELECT * FROM ev_sales
   ORDER BY `FY26 Units Sold` DESC;

 SELECT DISTINCT Category FROM ev_sales;

 SELECT * FROM ev_sales
   WHERE `YoY Growth (%)` > 0.3;

 SELECT SUM(`FY26 Units Sold`) FROM ev_sales;

 SELECT AVG(`FY25 Units Sold`) FROM ev_sales;

 SELECT MAX(`FY26 Units Sold`) FROM ev_sales;

 SELECT MIN(`FY25 Units Sold`) FROM ev_sales;

 SELECT COUNT(*) FROM ev_sales;

 SELECT Category,
(`FY26 Units Sold` - `FY25 Units Sold`) AS Sales_Diff
FROM ev_sales;

 SELECT Category,
ROUND(`YoY Growth (%)`,2) AS Growth
FROM ev_sales;

 SELECT * FROM ev_sales
WHERE `FY26 Units Sold` > (
    SELECT AVG(`FY26 Units Sold`) FROM ev_sales
    );

 SELECT Category,
    CASE 
    WHEN `YoY Growth (%)` > 1 THEN 'High'
    WHEN `YoY Growth (%)` > 0.5 THEN 'Medium'
    ELSE 'Low'
    END AS Growth_Level
    FROM ev_sales;

 SELECT * FROM ev_sales
    ORDER BY `FY25 Units Sold` ASC
    LIMIT 1;

 SELECT Category,
    (`FY26 Units Sold` * 1.0 / `FY25 Units Sold`) AS Growth_Ratio
    FROM ev_sales;

 SELECT * FROM ev_sales
    ORDER BY `FY26 Units Sold` DESC,
    `YoY Growth (%)` DESC;
    
select  * from global_ev;

SELECT e.Category, g.country, g.sales
FROM ev_sales e
JOIN global_ev g
ON e.Category = g.segment;

SELECT e.Category, SUM(g.sales)
FROM ev_sales e
JOIN global_ev g
ON e.Category = g.segment
GROUP BY e.Category;

SELECT e.Category, g.year, g.sales
FROM ev_sales e
INNER JOIN global_ev g
ON e.Category = g.segment
ORDER BY g.year;

SELECT e.Category, g.country
FROM ev_sales e
LEFT JOIN global_ev g
ON e.Category = g.segment;

SELECT e.Category, COUNT(g.country)
FROM ev_sales e
JOIN global_ev g
ON e.Category = g.segment
GROUP BY e.Category;

SELECT Category, `FY26 Units Sold`
FROM ev_sales
ORDER BY `FY26 Units Sold` DESC;

SELECT country, SUM(sales) AS total_sales
FROM global_ev
GROUP BY country
ORDER BY total_sales DESC;

SELECT Category,
(`FY26 Units Sold` - `FY25 Units Sold`) AS diff
FROM ev_sales
ORDER BY diff DESC;

SELECT * FROM ev_sales
WHERE `FY26 Units Sold` > (
SELECT AVG(`FY26 Units Sold`) FROM ev_sales
);

SELECT * FROM global_ev
WHERE sales = (
SELECT MAX(sales) FROM global_ev
);

SELECT Category, `FY26 Units Sold`
FROM ev_sales
WHERE `FY26 Units Sold` = (
SELECT MAX(`FY26 Units Sold`) FROM ev_sales
);

SELECT * FROM global_ev
WHERE country IN (
SELECT DISTINCT country FROM global_ev
WHERE sales > 100000
);

SELECT Category,
`FY26 Units Sold`,
RANK() OVER (ORDER BY `FY26 Units Sold` DESC) AS rank_no
FROM ev_sales;

SELECT country, sales,
DENSE_RANK() OVER (ORDER BY sales DESC) AS rank_no
FROM global_ev;

SELECT country, sales,
ROW_NUMBER() OVER (ORDER BY sales DESC) AS row_no
FROM global_ev;

SELECT Category,
SUM(`FY26 Units Sold`) OVER () AS total_sales
FROM ev_sales;

SELECT country, sales,
SUM(sales) OVER (PARTITION BY country) AS country_total
FROM global_ev;

SELECT e.Category, g.country, g.sales,
RANK() OVER (ORDER BY g.sales DESC) AS rank_no
FROM ev_sales e
JOIN global_ev g
ON e.Category = g.segment;

SELECT e.Category, g.country,
SUM(g.sales) OVER (PARTITION BY g.country) AS total_country_sales
FROM ev_sales e
JOIN global_ev g
ON e.Category = g.segment;

SELECT e.Category, g.sales
FROM ev_sales e
JOIN global_ev g
ON e.Category = g.segment
WHERE g.sales > (
SELECT AVG(sales) FROM global_ev
);

SELECT * FROM global_ev
WHERE sales > (
SELECT AVG(sales) FROM global_ev
WHERE country = 'India'
);

SELECT Category,
(`FY26 Units Sold` * 1.0 / `FY25 Units Sold`) AS growth_ratio
FROM ev_sales
ORDER BY growth_ratio DESC;

SELECT country,
AVG(sales) AS avg_sales
FROM global_ev
GROUP BY country
ORDER BY avg_sales DESC;

SELECT Category,
CASE 
WHEN `YoY Growth (%)` > 1 THEN 'High'
WHEN `YoY Growth (%)` > 0.5 THEN 'Medium'
ELSE 'Low'
END AS growth_level
FROM ev_sales;

SELECT country, sales,
CASE 
WHEN sales > 100000 THEN 'High'
ELSE 'Low'
END AS sales_level
FROM global_ev;

SELECT * FROM global_ev
ORDER BY sales DESC
LIMIT 5;

SELECT * FROM ev_sales
WHERE `FY26 Units Sold` = (
SELECT MIN(`FY26 Units Sold`) FROM ev_sales
);

SELECT e.Category, g.country,
AVG(g.sales) OVER () AS overall_avg
FROM ev_sales e
JOIN global_ev g
ON e.Category = g.segment;

SELECT country, sales,
LAG(sales) OVER (ORDER BY year) AS prev_sales
FROM global_ev;

SELECT Region, sales,
LEAD(sales) OVER (ORDER BY year) AS next_sales
FROM global_ev;