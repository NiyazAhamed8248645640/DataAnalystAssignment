CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE bookings (id INTEGER PRIMARY KEY, user_id INTEGER, date DATE);
CREATE TABLE booking_commercials (booking_id INTEGER, item_id INTEGER, qty INTEGER);
CREATE TABLE items (id INTEGER PRIMARY KEY, name TEXT, rate REAL);

SELECT 
    b.id AS booking_id, 
    SUM(bc.qty * i.rate) AS total_amount
FROM bookings b
JOIN booking_commercials bc ON b.id = bc.booking_id
JOIN items i ON bc.item_id = i.id
WHERE b.date BETWEEN '2021-11-01' AND '2021-11-30'
GROUP BY b.id;