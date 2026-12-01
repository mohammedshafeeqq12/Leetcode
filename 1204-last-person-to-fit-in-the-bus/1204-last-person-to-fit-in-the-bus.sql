WITH queue_weight AS (
    SELECT
        person_id,
        person_name,
        weight,
        turn,
        SUM(weight) OVER (
            ORDER BY turn
        ) AS total_weight
    FROM Queue
)

SELECT
    person_name
FROM queue_weight
WHERE total_weight <= 1000
ORDER BY turn DESC
LIMIT 1;