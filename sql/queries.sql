-- Query 1: Which line had the most delays in 2025?
--      YU leads BD by a wide margin, so a tie isn't a concern.
SELECT line, COUNT(*) AS num_delays
FROM subway_delays
WHERE delay_date >= '2025-01-01' AND delay_date < '2026-01-01'
GROUP BY line
ORDER BY COUNT(*) DESC
LIMIT 1;


-- Query 2: Which day of the week had the most delays?
WITH day_counts AS (
    SELECT day, COUNT(*) AS num_delays
    FROM subway_delays
    WHERE delay_date >= '2025-01-01' AND delay_date < '2026-01-01'
    GROUP BY day
)
SELECT day, num_delays
FROM day_counts
WHERE num_delays = (SELECT MAX(num_delays) FROM day_counts);

-- Query 3: Which month had the most delays in 2025?

/*
SELECT STRFTIME('%m', delay_date) AS month,
           COUNT(*) AS num_delays
FROM subway_delays
WHERE delay_date >= '2025-01-01' AND delay_date <'2026-01-01'
GROUP BY month
ORDER BY COUNT(*) DESC;    
*/

WITH month_counts AS(
    SELECT STRFTIME('%m', delay_date) AS month,
           COUNT(*) AS num_delays
    FROM subway_delays
    WHERE delay_date >= '2025-01-01' AND delay_date <'2026-01-01'
    GROUP BY month 
)

SELECT month, num_delays
FROM month_counts
WHERE num_delays = (SELECT MAX(num_delays) FROM month_counts);

-- Query 4: Which hour of the day had the most delays in Q4 2025?

/*-- Order all hours by number of delays in desc order.
SELECT STRFTIME('%H', delay_time) AS hour,
           COUNT(*) as num_delays
FROM subway_delays
WHERE delay_date >= '2025-10-01' AND delay_date < '2026-01-01'
GROUP BY hour
ORDER BY COUNT(*) DESC;
*/

/*-- Order all hours in chronological order.
SELECT STRFTIME('%H', delay_time) AS hour,
           COUNT(*) as num_delays
FROM subway_delays
WHERE delay_date >= '2025-10-01' AND delay_date < '2026-01-01'
GROUP BY hour
ORDER BY hour ASC;
*/
WITH Q4_hour_counts AS (
    SELECT STRFTIME('%H', delay_time) AS hour,
           COUNT(*) as num_delays
    FROM subway_delays
    WHERE delay_date >= '2025-10-01' AND delay_date < '2026-01-01'
    GROUP BY hour
)

SELECT hour, num_delays
FROM Q4_hour_counts
WHERE num_delays = (SELECT MAX(num_delays) FROM Q4_hour_counts);

-- Query 5: What was the average delay length per line in 2025?

SELECT line, AVG(delay_minutes) AS avg_delay_length
FROM subway_delays
WHERE delay_date >= '2025-01-01' AND delay_date < '2026-01-01'
GROUP BY line;

/*
WITH line_delay_avgs AS (
    SELECT line, AVG(delay_minutes) AS avg_delay_length
    FROM subway_delays
    WHERE delay_date <= '2025-01-01' AND delay_date < '2026-01-01'
    GROUP BY line;
)
*/

