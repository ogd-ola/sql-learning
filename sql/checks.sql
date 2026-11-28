/*
Query 1: Data Quality Check (Are 'line' values consistent?
                             Note: Found 26 unique line values
                                   with many containing 'YU'
                                   such as 'YU/BD, YU/ BD'
                            )
*/ 

SELECT line, COUNT(*) AS num_delays
FROM subway_delays
WHERE delay_date >= '2025-01-01' AND delay_date < '2026-01-01'
GROUP BY line
ORDER BY COUNT(*) DESC;
