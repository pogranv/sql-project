WITH CarStats AS (
    -- Считаем личную стату каждой машины
    SELECT 
        c.name AS car_name,
        c.class AS car_class,
        cl.country AS car_country,
        AVG(r.position) AS average_position,
        COUNT(r.race) AS race_count
    FROM Cars c
    JOIN Results r ON c.name = r.car
    JOIN Classes cl ON c.class = cl.class
    GROUP BY c.name, c.class, cl.country
),
ClassStats AS (
    -- Считаем общий средний показатель по всему классу
    SELECT 
        c.class,
        AVG(r.position) AS class_avg_position
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.class
)
SELECT 
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cs.car_country
FROM CarStats cs
JOIN ClassStats cls ON cs.car_class = cls.class
-- Оставляем машины, позиция которых < (лучше) чем в среднем по классу
WHERE cs.average_position < cls.class_avg_position
ORDER BY cs.car_class ASC, cs.average_position ASC;
