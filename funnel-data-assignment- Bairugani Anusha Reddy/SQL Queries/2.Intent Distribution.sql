--Intent Distribution 
/*from message, compute % share of detected_Intent
(treat NULL/empty as unknow).
ouput: intent,count,pct_of_total.
indentify top2 intents most correllated with 
Purchase(Join via session_id)*/


--step1: count the number of messages for each intent
WITH intent_counts AS(
	SELECT 
	--replaces NULL or empty string with unknow
		ISNULL(NULLIF(detected_intent, ''), 'unknown') AS intent,
		count(*) AS count
	FROM messages
	GROUP BY ISNULL(NULLIF(detected_intent,''),'unknown')
),
--step2: compute total number of messages
total AS ( 
    SELECT SUM(count)  AS total_count
	FROM intent_counts
)
--step3: calculate percentage share of each intent
SELECT
	i.intent,
	i.count,
	CAST(ROUND((i.count * 100.0/ t.total_count),2) AS FLOAT) AS pct_of_total
FROM intent_counts i
CROSS JOIN total t
ORDER BY i.count DESC;

--FIND TOP 2 INTENTS MOST CORRELATED WITH PURCHASE

--step1: identify sessions where a purchase event occured 
WITH purchase_sessions AS (
     SELECT DISTINCT session_id
	 FROM events
	 WHERE event_name = 'Purchase'
),
--step2 count messages per intent in purchase sessions
intent_in_purchase AS (
   SELECT
      ISNULL(NULLIF(m.detected_intent, ''), 'unknown') AS intent,
	  count(*) AS count
   FROM messages m
   JOIN purchase_sessions p 
     ON m.session_id = p.session_id
   GROUP BY ISNULL(NULLIF(m.detected_intent,''),'unknown')
)
--step3: get top 2 intents by count  
   SELECT TOP 2
        intent,
		count
FROM intent_in_purchase
ORDER BY count DESC;