CREATE DATABASE IT_support_analysis;
USE IT_support_analysis;
SELECT COUNT(*) AS total_agents  FROM dbo.agents;
SELECT COUNT(*) AS total_merchants  FROM dbo.merchants;
SELECT COUNT(*) AS total_tickets  FROM dbo.tickets;
SELECT ticket_id, COUNT(*) AS duplicate_count
FROM dbo.tickets
GROUP BY ticket_id
HAVING COUNT(*) > 1;
SELECT COUNT(*) AS missing_agents
FROM dbo.tickets
WHERE assigned_agent_id IS NULL;

SELECT ticket_status, COUNT(*) AS missing_agents
FROM dbo.tickets
WHERE assigned_agent_id IS NULL
GROUP BY ticket_status;

SELECT
COUNT(1) AS total_tickets,
COUNT(1) - COUNT(merchant_id) AS missing_merchants,
COUNT(1) - COUNT(first_response_at) AS missing_response,
COUNT(1) - COUNT(closed_at) AS missing_closed,
COUNT(1) - COUNT(ttfr_hours) AS missing_ttfr,
COUNT(1) - COUNT(resolution_hours) AS missing_resolution,
COUNT(1) - COUNT(csat_score) AS missing_csat
FROM dbo.tickets;

SELECT
ticket_status,
COUNT(1) AS total_tickets,
COUNT(1) - COUNT(assigned_agent_id) AS missing_agents,
COUNT(1) - COUNT(first_response_at) AS missing_response,
COUNT(1) - COUNT(closed_at) AS missing_closed,
COUNT(1) - COUNT(csat_score) AS missing_csat
FROM dbo.tickets
GROUP BY ticket_status;

SELECT TOP 20
ticket_id,
created_at,
first_response_at,
closed_at
FROM dbo.tickets
ORDER BY ticket_id;

SELECT TOP 20
ticket_id,
created_at,
TRY_CONVERT(datetime2, created_at, 3) AS new_created_at
FROM dbo.tickets
ORDER BY ticket_id;

SELECT
COUNT(created_at) - COUNT(TRY_CONVERT(datetime2, created_at, 3)) AS invalid_created,
COUNT(first_response_at) - COUNT(TRY_CONVERT(datetime2, first_response_at, 3)) AS invalid_response,
COUNT(closed_at) - COUNT(TRY_CONVERT(datetime2, closed_at, 3)) AS invalid_closed
FROM dbo.tickets;

SELECT COUNT(1) AS invalid_timeline
FROM dbo.tickets
WHERE TRY_CONVERT(datetime2, first_response_at, 3) < TRY_CONVERT(datetime2, created_at, 3)
OR TRY_CONVERT(datetime2, closed_at, 3) < TRY_CONVERT(datetime2, first_response_at, 3)
OR TRY_CONVERT(datetime2, closed_at, 3) < TRY_CONVERT(datetime2, created_at, 3);
SELECT
MIN(TRY_CONVERT(datetime2, created_at, 3)) AS earliest_created,
MAX(TRY_CONVERT(datetime2, created_at, 3)) AS latest_created,
MIN(TRY_CONVERT(datetime2, first_response_at, 3)) AS earliest_response,
MAX(TRY_CONVERT(datetime2, first_response_at, 3)) AS latest_response,
MIN(TRY_CONVERT(datetime2, closed_at, 3)) AS earliest_closed,
MAX(TRY_CONVERT(datetime2, closed_at, 3)) AS latest_closed
FROM dbo.tickets;

SELECT
MIN(TRY_CONVERT(datetime2, created_at, 3)) AS earliest_created,
MAX(TRY_CONVERT(datetime2, created_at, 3)) AS latest_created,
MIN(TRY_CONVERT(datetime2, first_response_at, 3)) AS earliest_response,
MAX(TRY_CONVERT(datetime2, first_response_at, 3)) AS latest_response,
MIN(TRY_CONVERT(datetime2, closed_at, 3)) AS earliest_closed,
MAX(TRY_CONVERT(datetime2, closed_at, 3)) AS latest_closed
FROM dbo.tickets;

ALTER TABLE dbo.tickets
ADD created_at_clean datetime2,
first_response_at_clean datetime2,
closed_at_clean datetime2;

UPDATE dbo.tickets
SET created_at_clean = TRY_CONVERT(datetime2, created_at, 3),
first_response_at_clean = TRY_CONVERT(datetime2, first_response_at, 3),
closed_at_clean = TRY_CONVERT(datetime2, closed_at, 3);

SELECT
COUNT(1) AS total_tickets,
COUNT(created_at_clean) AS valid_created,
COUNT(first_response_at_clean) AS valid_response,
COUNT(closed_at_clean) AS valid_closed
FROM dbo.tickets;

SELECT TOP 20
t.ticket_id,
t.assigned_agent_id,
a.agent_name,
t.ticket_status
FROM dbo.tickets AS t
LEFT JOIN dbo.agents AS a
ON t.assigned_agent_id = a.agent_id;

SELECT COUNT(1) AS unmatched_agents
FROM dbo.tickets AS t
LEFT JOIN dbo.agents AS a
ON t.assigned_agent_id = a.agent_id
WHERE t.assigned_agent_id IS NOT NULL
AND a.agent_id IS NULL;

SELECT COUNT(1) AS unmatched_merchants
FROM dbo.tickets AS t
LEFT JOIN dbo.merchants AS m
ON t.merchant_id = m.merchant_id
WHERE m.merchant_id IS NULL;

SELECT COUNT(1) AS total_joined_tickets
FROM dbo.tickets AS t
LEFT JOIN dbo.agents AS a
ON t.assigned_agent_id = a.agent_id
LEFT JOIN dbo.merchants AS m
ON t.merchant_id = m.merchant_id;

SELECT
ticket_status,
COUNT(1) AS total_tickets,
ROUND(COUNT(1) * 100.0 / (SELECT COUNT(1) FROM dbo.tickets), 2) AS percentage
FROM dbo.tickets
GROUP BY ticket_status;

SELECT
category,
COUNT(1) AS total_tickets
FROM dbo.tickets
GROUP BY category
ORDER BY total_tickets DESC;

SELECT
category,
sub_category,
COUNT(1) AS total_tickets
FROM dbo.tickets
GROUP BY category, sub_category
ORDER BY total_tickets DESC;

SELECT
priority,
COUNT(1) AS total_tickets
FROM dbo.tickets
GROUP BY priority
ORDER BY total_tickets DESC;


SELECT
priority,
COUNT(1) AS total_closed,
ROUND(AVG(ttfr_hours), 2) AS avg_response_hours,
ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours
FROM dbo.tickets
WHERE ticket_status = 'Closed'
GROUP BY priority
ORDER BY priority;

SELECT
response_breached,
resolution_breached,
COUNT(1) AS total_tickets
FROM dbo.tickets
WHERE ticket_status = 'Closed'
GROUP BY response_breached, resolution_breached;

SELECT
category,
COUNT(1) AS total_closed,
SUM(CAST(resolution_breached AS INT)) AS breached_tickets,
ROUND(AVG(CAST(resolution_breached AS FLOAT)) * 100, 2) AS breach_rate
FROM dbo.tickets
WHERE ticket_status = 'Closed'
GROUP BY category
ORDER BY breach_rate DESC;

SELECT
a.agent_name,
a.primary_category,
a.tier,
COUNT(1) AS total_closed,
ROUND(AVG(CAST(t.resolution_breached AS FLOAT)) * 100, 2) AS breach_rate
FROM dbo.tickets AS t
JOIN dbo.agents AS a
ON t.assigned_agent_id = a.agent_id
WHERE t.ticket_status = 'Closed'
GROUP BY a.agent_id, a.agent_name, a.primary_category, a.tier
ORDER BY breach_rate DESC;

SELECT
a.primary_category,
a.tier,
COUNT(1) AS total_closed,
ROUND(AVG(t.resolution_hours), 2) AS avg_resolution,
ROUND(AVG(CAST(t.resolution_breached AS FLOAT)) * 100, 2) AS breach_rate
FROM dbo.tickets AS t
JOIN dbo.agents AS a
ON t.assigned_agent_id = a.agent_id

SELECT
category,
priority,
COUNT(1) AS total_closed,
ROUND(AVG(resolution_hours), 2) AS avg_resolution,
ROUND(AVG(CAST(resolution_breached AS FLOAT)) * 100, 2) AS breach_rate
FROM dbo.tickets
WHERE ticket_status = 'Closed'
GROUP BY category, priority
ORDER BY category, priority;

SELECT
category,
sub_category,
COUNT(1) AS total_closed,
SUM(CAST(resolution_breached AS INT)) AS breached_tickets,
ROUND(AVG(resolution_hours), 2) AS avg_resolution,
ROUND(AVG(CAST(resolution_breached AS FLOAT)) * 100, 2) AS breach_rate
FROM dbo.tickets
WHERE ticket_status = 'Closed'
GROUP BY category, sub_category
ORDER BY breach_rate DESC;

SELECT
a.agent_name,
COUNT(t.ticket_id) AS total_assigned,
SUM(CASE WHEN t.ticket_status = 'Closed'
THEN 1 ELSE 0 END) AS closed_tickets,
SUM(CASE WHEN t.ticket_status = 'Not Closed'
THEN 1 ELSE 0 END) AS not_closed_tickets
FROM dbo.agents AS a
LEFT JOIN dbo.tickets AS t
ON a.agent_id = t.assigned_agent_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_assigned DESC;

SELECT
category,
priority,
COUNT(1) AS pending_tickets
FROM dbo.tickets
WHERE ticket_status = 'Not Closed'
GROUP BY category, priority
ORDER BY pending_tickets DESC;

SELECT
m.merchant_id,
COUNT(t.ticket_id) AS total_tickets,
SUM(CASE WHEN t.ticket_status = 'Closed'
THEN 1 ELSE 0 END) AS closed_tickets,
SUM(CASE WHEN t.ticket_status = 'Not Closed'
THEN 1 ELSE 0 END) AS pending_tickets,
ROUND(AVG(t.resolution_hours), 2) AS avg_resolution
FROM dbo.merchants AS m
LEFT JOIN dbo.tickets AS t
ON m.merchant_id = t.merchant_id
GROUP BY m.merchant_id
ORDER BY total_tickets DESC;

SELECT
FORMAT(created_at_clean, 'yyyy-MM') AS ticket_month,
COUNT(1) AS total_tickets,
SUM(CASE WHEN ticket_status = 'Closed'
THEN 1 ELSE 0 END) AS closed_tickets,
SUM(CASE WHEN ticket_status = 'Not Closed'
THEN 1 ELSE 0 END) AS pending_tickets,
ROUND(AVG(resolution_hours), 2) AS avg_resolution
FROM dbo.tickets
GROUP BY FORMAT(created_at_clean, 'yyyy-MM')
ORDER BY ticket_month;
WHERE t.ticket_status = 'Closed'
GROUP BY a.primary_category, a.tier
ORDER BY a.primary_category, a.tier;

