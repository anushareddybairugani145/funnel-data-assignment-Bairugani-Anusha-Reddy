--Cancellation policy check(SLA-Service Level Agreement)
/* Cancellation allowed within 60 minutes of 
orders.created_at. usa CTEes/window function when it helps. 
Assume UTC (ensures all time comparisons are consistent)*/
--SELECT*FROM orders
WITH cancellation_check AS(
    SELECT 
	    Order_id,
		created_at,
		canceled_at,
		CASE 
		   WHEN canceled_at IS NOT NULL THEN 1 ELSE 0
        END AS is_canceled,

		CASE 
		   WHEN canceled_at IS NOT NULL AND DATEDIFF(MINUTE,created_at,canceled_at) > 60
		   THEN 1 ELSE 0
		END AS is_violation
	FROM orders
)

SELECT
    COUNT(*) AS total_orders,
	SUM(is_canceled) AS canceled,
	SUM(is_violation) AS violations,
	CAST(SUM(is_violation) * 100.0 / NULLIF(SUM(is_canceled),0) AS DECIMAL(5,2)) AS violation_rate_pct
from cancellation_check;