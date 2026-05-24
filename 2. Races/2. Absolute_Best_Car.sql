SELECT 
    c.name AS car_name,
    c.class AS car_class,
    AVG(r.position) AS average_position,
    COUNT(r.race) AS race_count,
    cl.country AS car_country
FROM Cars c
JOIN Results r ON c.name = r.car
JOIN Classes cl ON c.class = cl.class
GROUP BY c.name, c.class, cl.country
-- Сначала по минимальной позиции, если ничья, то по алфавиту названия машины
ORDER BY average_position ASC, car_name ASC 
LIMIT 1;
