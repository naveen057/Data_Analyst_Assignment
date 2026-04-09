-- PlatinumRx Assignment
-- Clinic Queries

-- Q1: Find the revenue we got from each sales channel in a given year (e.g., 2021)
SELECT sales_channel, SUM(amount) AS revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

-- Q2: Find top 10 the most valuable customers for a given year (e.g., 2021)
SELECT c.uid, c.name, SUM(cs.amount) AS total_revenue
FROM customer c
JOIN clinic_sales cs ON c.uid = cs.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_revenue DESC
LIMIT 10;

-- Q3: Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year (e.g., 2021)
WITH monthly_revenue AS (
    SELECT MONTH(datetime) AS mth, SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
),
monthly_expenses AS (
    SELECT MONTH(datetime) AS mth, SUM(amount) AS total_expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
)
SELECT r.mth AS month, 
       r.total_revenue, 
       COALESCE(e.total_expense, 0) AS total_expense,
       (r.total_revenue - COALESCE(e.total_expense, 0)) AS profit,
       CASE WHEN (r.total_revenue - COALESCE(e.total_expense, 0)) > 0 THEN 'profitable' ELSE 'not-profitable' END AS status
FROM monthly_revenue r
LEFT JOIN monthly_expenses e ON r.mth = e.mth;

-- Q4: For each city find the most profitable clinic for a given month (e.g., Oct 2021)
WITH clinic_profit AS (
    SELECT c.cid, c.clinic_name, c.city,
           COALESCE((SELECT SUM(amount) FROM clinic_sales cs WHERE cs.cid = c.cid AND YEAR(datetime) = 2021 AND MONTH(datetime) = 10), 0) - 
           COALESCE((SELECT SUM(amount) FROM expenses e WHERE e.cid = c.cid AND YEAR(datetime) = 2021 AND MONTH(datetime) = 10), 0) AS profit
    FROM clinics c
),
ranked_clinics AS (
    SELECT cid, clinic_name, city, profit,
           ROW_NUMBER() OVER(PARTITION BY city ORDER BY profit DESC) as rnk
    FROM clinic_profit
)
SELECT city, cid, clinic_name, profit
FROM ranked_clinics
WHERE rnk = 1;

-- Q5: For each state find the second least profitable clinic for a given month (e.g., Oct 2021)
WITH clinic_profit AS (
    SELECT c.cid, c.clinic_name, c.state,
           COALESCE((SELECT SUM(amount) FROM clinic_sales cs WHERE cs.cid = c.cid AND YEAR(datetime) = 2021 AND MONTH(datetime) = 10), 0) - 
           COALESCE((SELECT SUM(amount) FROM expenses e WHERE e.cid = c.cid AND YEAR(datetime) = 2021 AND MONTH(datetime) = 10), 0) AS profit
    FROM clinics c
),
ranked_clinics AS (
    SELECT cid, clinic_name, state, profit,
           ROW_NUMBER() OVER(PARTITION BY state ORDER BY profit ASC) as rnk
    FROM clinic_profit
)
SELECT state, cid, clinic_name, profit
FROM ranked_clinics
WHERE rnk = 2;