SELECT * FROM bookings 
ORDER BY date DESC 
LIMIT 1;

SELECT 
    b.id AS booking_id, 
    SUM(bc.qty * i.rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.id = bc.booking_id
JOIN items i ON bc.item_id = i.id
WHERE b.date BETWEEN '2021-11-01' AND '2021-11-30'
GROUP BY b.id;

SELECT 
    b.id AS booking_id, 
    SUM(bc.qty * i.rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.id = bc.booking_id
JOIN items i ON bc.item_id = i.id
GROUP BY b.id
HAVING total_bill > 1000;

WITH MonthlyStats AS (
    SELECT 
        strftime('%m', b.date) AS Month,
        i.name AS Item_Name,
        SUM(bc.qty) AS Total_Qty,
        RANK() OVER(PARTITION BY strftime('%m', b.date) ORDER BY SUM(bc.qty) DESC) as TopRank,
        RANK() OVER(PARTITION BY strftime('%m', b.date) ORDER BY SUM(bc.qty) ASC) as BottomRank
    FROM bookings b
    JOIN booking_commercials bc ON b.id = bc.booking_id
    JOIN items i ON bc.item_id = i.id
    GROUP BY 1, 2
)
SELECT Month, Item_Name, Total_Qty 
FROM MonthlyStats 
WHERE TopRank = 1 OR BottomRank = 1;

SELECT 
    b.id AS booking_id, 
    SUM(bc.qty * i.rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.id = bc.booking_id
JOIN items i ON bc.item_id = i.id
GROUP BY b.id
ORDER BY total_bill DESC
LIMIT 1 OFFSET 1;