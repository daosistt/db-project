/* Information about stations located in Russia */

SELECT city, tracks_num
FROM rsystem.stations
WHERE country = 'Russia';




/* Average number of wagons by train type */

SELECT type, ROUND(AVG(wagons_num), 2)  as avg_wagons_num
FROM rsystem.trains
GROUP BY type
ORDER BY avg_wagons_num ASC;




/* Three the most long routes by duration */

SELECT id, arrival_time - departure_time as duration
FROM rsystem.routes
ORDER BY duration DESC
LIMIT 3;




/* Division tickets on categories by price and counting amount of tickets in each category */

WITH tmp_data AS
(
    SELECT
        CASE
            WHEN price < 2500 THEN 'cheap'
            WHEN price >= 2500 AND price < 8000 THEN 'normal'
            WHEN price >= 8000 THEN 'expensive'
        END AS category
    FROM rsystem.tickets
    ORDER BY price
)
SELECT category, count(*)
FROM tmp_data
GROUP BY category;




/* Company routes with arrival in 2024'th year */

SELECT cmpr.route_id, c.name AS company_name, r.arrival_time
FROM rsystem.companies AS c
JOIN 
    rsystem.company_routes AS  cmpr ON cmpr.company_id = c.id
JOIN 
    rsystem.routes AS  r ON r.id = cmpr.route_id
WHERE EXTRACT (YEAR FROM r.arrival_time) = 2024
ORDER BY r.arrival_time ASC; 




/* Products with ranking by profiy */

SELECT id, type, profit,
       RANK() OVER (ORDER BY profit DESC) AS profit_rank
FROM rsystem.products;




/* Routes without selled tickets */

SELECT r.*
FROM rsystem.routes AS r
WHERE NOT EXISTS (
    SELECT 1 FROM rsystem.tickets AS t 
    WHERE t.route_id = r.id
);




/* Full information about company routes */

SELECT
    r.id AS route_id,
    r.departure_time,
    r.arrival_time,
    c.name AS company_name,
    p.type AS product_type,
    p.weight,
    p.profit
FROM
    rsystem.routes AS r
JOIN
    rsystem.company_routes AS cmpr ON r.id = cmpr.route_id
JOIN
    rsystem.companies AS c ON cmpr.company_id = c.id
JOIN
    rsystem.products AS p ON cmpr.product_id = p.id
ORDER BY p.profit DESC
LIMIT 10;




/* Total profit by company route */

SELECT
    c.id AS company_id,
    c.name AS company_name,
    p.type AS product_type,
    p.profit,
    SUM(p.profit) OVER (PARTITION BY c.id ORDER BY p.profit DESC) AS cumulative_profit
FROM
    rsystem.companies AS c
JOIN
    rsystem.company_routes AS cmpr ON c.id = cmpr.company_id
JOIN
    rsystem.products AS p ON cmpr.product_id = p.id
WHERE p.profit > 100
ORDER BY cumulative_profit DESC;




/* Passengers of routes with departure in 2025'th year */

SELECT p.id, p.name, p.passport
FROM 
    rsystem.passengers AS p
WHERE p.id IN 
    (
        SELECT t.passg_id
        FROM rsystem.tickets AS t
        JOIN 
            rsystem.routes AS r ON t.route_id = r.id
        WHERE EXTRACT(YEAR FROM r.departure_time) = 2025
    )
ORDER BY p.id;
