CREATE TABLE clinic_sales (id INTEGER PRIMARY KEY, sales_channel TEXT, amount REAL, date DATE);
CREATE TABLE expenses (id INTEGER PRIMARY KEY, category TEXT, amount REAL, date DATE);

SELECT sales_channel, SUM(amount) as total_revenue
FROM clinic_sales
GROUP BY sales_channel;