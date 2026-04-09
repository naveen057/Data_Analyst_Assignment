-- PlatinumRx Assignment
-- Hotel Queries

-- Q1: For every user in the system, get the user_id and last booked room_no
SELECT user_id, room_no
FROM (
    SELECT user_id, room_no,
           ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) as rn
    FROM bookings
) t
WHERE rn = 1;

-- Q2: Get booking_id and total billing amount of every booking created in November, 2021
SELECT b.booking_id, SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(b.booking_date) = 2021 AND MONTH(b.booking_date) = 11
GROUP BY b.booking_id;

-- Q3: Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount > 1000
SELECT bc.bill_id, SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021 AND MONTH(bc.bill_date) = 10
GROUP BY bc.bill_id
HAVING bill_amount > 1000;

-- Q4: Determine the most ordered and least ordered item of each month of year 2021
WITH MonthlyItemQuantities AS (
    SELECT MONTH(b.booking_date) AS month, bc.item_id, i.item_name, SUM(bc.item_quantity) as total_qty
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(b.booking_date) = 2021
    GROUP BY MONTH(b.booking_date), bc.item_id, i.item_name
),
RankedItems AS (
    SELECT month, item_name, total_qty,
           RANK() OVER(PARTITION BY month ORDER BY total_qty DESC) as max_rnk,
           RANK() OVER(PARTITION BY month ORDER BY total_qty ASC) as min_rnk
    FROM MonthlyItemQuantities
)
SELECT month, item_name, total_qty, 
       CASE WHEN max_rnk = 1 THEN 'Most Ordered' ELSE 'Least Ordered' END as status
FROM RankedItems
WHERE max_rnk = 1 OR min_rnk = 1;

-- Q5: Find the customers with the second highest bill value of each month of year 2021
WITH MonthlyUserBills AS (
    SELECT MONTH(bc.bill_date) as month, b.user_id, SUM(bc.item_quantity * i.item_rate) as total_bill
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), b.user_id
),
RankedUsers AS (
    SELECT month, user_id, total_bill,
           DENSE_RANK() OVER(PARTITION BY month ORDER BY total_bill DESC) as rnk
    FROM MonthlyUserBills
)
SELECT month, user_id, total_bill
FROM RankedUsers
WHERE rnk = 2;