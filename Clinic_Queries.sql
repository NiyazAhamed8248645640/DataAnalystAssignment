SELECT 
    sales_channel, 
    SUM(amount) AS total_revenue
FROM clinic_sales
GROUP BY sales_channel;

WITH MonthlyRevenue AS (
    SELECT strftime('%Y-%m', date) as month, SUM(amount) as rev 
    FROM clinic_sales GROUP BY 1
),
MonthlyExpenses AS (
    SELECT strftime('%Y-%m', date) as month, SUM(amount) as exp 
    FROM expenses GROUP BY 1
)
SELECT 
    r.month,
    r.rev AS total_revenue,
    e.exp AS total_expenses,
    (r.rev - e.exp) AS profit_loss
FROM MonthlyRevenue r
LEFT JOIN MonthlyExpenses e ON r.month = e.month;