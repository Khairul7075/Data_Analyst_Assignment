-- Q1: Revenue from each sales channel (2021)
SELECT sales_channel, SUM(amount) AS revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel;

-- Q2: Top 10 most valuable customers (2021)
SELECT uid, SUM(amount) AS total_spent
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- Q3: Month-wise revenue, expense, profit, status (2021)
WITH rev AS (
    SELECT strftime('%m', datetime) AS month, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY strftime('%m', datetime)
),
exp AS (
    SELECT strftime('%m', datetime) AS month, SUM(amount) AS expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY strftime('%m', datetime)
)
SELECT r.month,
       COALESCE(r.revenue, 0) AS revenue,
       COALESCE(e.expense, 0) AS expense,
       COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) AS profit,
       CASE WHEN COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) > 0
            THEN 'Profitable' ELSE 'Not Profitable' END AS status
FROM rev r
LEFT JOIN exp e ON r.month = e.month
ORDER BY r.month;

-- Q4: Most profitable clinic per city (2021)
WITH revenue AS (
    SELECT cid, strftime('%m', datetime) AS month, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY cid, strftime('%m', datetime)
),
expense AS (
    SELECT cid, strftime('%m', datetime) AS month, SUM(amount) AS expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY cid, strftime('%m', datetime)
),
profit AS (
    SELECT c.city, r.cid, r.month,
           (COALESCE(r.revenue, 0) - COALESCE(e.expense, 0)) AS profit
    FROM revenue r
    LEFT JOIN expense e ON r.cid = e.cid AND r.month = e.month
    JOIN clinics c ON c.cid = r.cid
)
SELECT city, cid, month, profit
FROM profit p
WHERE profit = (
    SELECT MAX(p2.profit)
    FROM profit p2
    WHERE p2.city = p.city AND p2.month = p.month
);

-- Q5: Second least profitable clinic per state (2021)
WITH revenue AS (
    SELECT cid, strftime('%m', datetime) AS month, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY cid, strftime('%m', datetime)
),
expense AS (
    SELECT cid, strftime('%m', datetime) AS month, SUM(amount) AS expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY cid, strftime('%m', datetime)
),
profit AS (
    SELECT c.state, r.cid, r.month,
           (COALESCE(r.revenue, 0) - COALESCE(e.expense, 0)) AS profit
    FROM revenue r
    LEFT JOIN expense e ON r.cid = e.cid AND r.month = e.month
    JOIN clinics c ON c.cid = r.cid
)
SELECT state, cid, month, profit
FROM profit p
WHERE 1 + (
    SELECT COUNT(DISTINCT p2.profit)
    FROM profit p2
    WHERE p2.state = p.state AND p2.month = p.month AND p2.profit < p.profit
) = 2;
