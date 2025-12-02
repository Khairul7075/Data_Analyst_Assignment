-- Q1: Last booked room per user
SELECT u.user_id, b.room_no
FROM users u
JOIN bookings b ON u.user_id = b.user_id
WHERE b.booking_date = (
    SELECT MAX(b2.booking_date)
    FROM bookings b2
    WHERE b2.user_id = u.user_id
);

-- Q2: Booking_id and total billing amount for bookings in Nov 2021
SELECT bc.booking_id,
       SUM(i.item_rate * bc.item_quantity) AS total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
JOIN bookings b ON bc.booking_id = b.booking_id
WHERE strftime('%Y', b.booking_date) = '2021'
  AND strftime('%m', b.booking_date) = '11'
GROUP BY bc.booking_id;

-- Q3: Bill_id and bill amount for bills in Oct 2021 with amount > 1000
SELECT bc.bill_id,
       SUM(i.item_rate * bc.item_quantity) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%Y', bc.bill_date) = '2021'
  AND strftime('%m', bc.bill_date) = '10'
GROUP BY bc.bill_id
HAVING SUM(i.item_rate * bc.item_quantity) > 1000;

-- Q4: Most and least ordered item of each month in 2021
WITH monthly_orders AS (
    SELECT strftime('%m', bc.bill_date) AS month,
           i.item_name,
           SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY strftime('%m', bc.bill_date), i.item_name
)
SELECT month, item_name, total_qty
FROM monthly_orders mo
WHERE total_qty = (
    SELECT MAX(total_qty) FROM monthly_orders WHERE month = mo.month
)
OR total_qty = (
    SELECT MIN(total_qty) FROM monthly_orders WHERE month = mo.month
);

-- Q5: Customers with the second highest bill value of each month in 2021
WITH monthly_bills AS (
    SELECT strftime('%m', bc.bill_date) AS month,
           u.user_id,
           SUM(i.item_rate * bc.item_quantity) AS bill_value
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN users u ON b.user_id = u.user_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY strftime('%m', bc.bill_date), u.user_id
)
SELECT mb.month, mb.user_id, mb.bill_value
FROM monthly_bills mb
WHERE 1 + (
    SELECT COUNT(DISTINCT mb2.bill_value)
    FROM monthly_bills mb2
    WHERE mb2.month = mb.month
      AND mb2.bill_value > mb.bill_value
) = 2;
