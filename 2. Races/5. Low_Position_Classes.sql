WITH CarAvgs AS (
    -- Средняя позиция для каждой машины
    SELECT 
        c.name AS car_name, 
        c.class AS car_class, 
        AVG(r.position) AS avg_pos,
        COUNT(r.race) AS race_count
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.name, c.class
),
ClassLowCount AS (
    -- Считаем, сколько машин с позицией больше 3.0 в каждом классе
    SELECT 
        car_class,
        COUNT(*) AS low_position_count
    FROM CarAvgs
    WHERE avg_pos > 3.0
    GROUP BY car_class
),
ClassTotals AS (
    -- Считаем общее количество гонок для всего класса
    SELECT 
        c.class AS car_class,
        COUNT(r.race) AS total_races
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.class
)
SELECT 
    ca.car_name,
    ca.car_class,
    ca.avg_pos AS average_position,
    ca.race_count,
    cl.country AS car_country,
    ct.total_races,
    clc.low_position_count
FROM CarAvgs ca
JOIN Classes cl ON ca.car_class = cl.class
JOIN ClassLowCount clc ON ca.car_class = clc.car_class
JOIN ClassTotals ct ON ca.car_class = ct.car_class
-- Выводим только те машины, чья позиция хуже 3.0
WHERE ca.avg_pos > 3.0
-- Сортируем так, чтобы классы с наибольшим числом машин были первыми
ORDER BY clc.low_position_count DESC, ca.car_class ASC;
