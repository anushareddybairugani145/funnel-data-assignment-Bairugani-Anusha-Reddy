--Funnel Conversion
--From event, build (Loaded -> Interact -> Clicks -> Purchase) by device 
--SELECT * FROM events

-- step1:Count unique users at each funnel step per device
WITH funnel AS (
SELECT 
	device,
	event_name,
	COUNT(DISTINCT user_id) AS users
	from events
	WHERE event_name IN('Loaded','Interact','Clicks','Purchase')
	GROUP BY device, event_name
),
--step2:Assign numeric order to each funnel step 
ordered AS (
	 Select
	     device,
		 event_name,
		 users,
		 CASE event_name 
		     WHEN 'Loaded' THEN 1  --1=Loaded
			 WHEN 'Interact' THEN 2  --2=Interact
			 WHEN 'Clicks' THEN 3     --3=Click
			 WHEN 'Purchase' THEN 4 
		  END AS step_order  ---4=Purchase
       FROM funnel
),

--Step3:Prepare setp_info for conversion Calculation 
step_info AS (
     SELECT 
	 device,
	 event_name AS step,
	 users,
	 step_order, --tells sql the correct funnel sequence.
	 MAX(users) OVER (PARTITION BY device) AS start_users,
	 LAG(users) OVER (PARTITION BY device ORDER BY step_order) AS prev_users
	 FROM ordered 
)
--final select 

SELECT
		COALESCE(step, 'unkown') AS step, 
		users,
		CAST(ROUND(100.0 * users /NULLIF(prev_users,0),2) AS FLOAT) AS conv_from_prev_pct,
		CAST(Round(100.0 * users /NULLIF(start_users,0),2) AS FLOAT) AS conv_from_start_pct,
		COALESCE(prev_users - users,0) AS drop_off, --Drop-off = prev_users - users
		device 
from step_info
ORDER BY device, step_order;