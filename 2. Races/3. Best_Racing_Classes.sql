WITH ClassPerformances AS (
    -- Считаем среднюю позицию всего класса и общее число гонок
    SELECT 
        c.class,
        AVG(r.position) AS class_avg_position,
        COUNT(r.race) AS total_races
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.class
),
MinClassAvg AS (
    -- Находим абсолютный минимум средней позиции среди классов
    SELECT MIN(class_avg_position) AS min_val 
    FROM ClassPerformances
),
CarStats AS (
    -- Считаем статистику для самих машин
    SELECT 
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position) AS average_position,
        COUNT(r.race) AS race_count
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.name, c.class
)
-- Объединяем таблицы. Оставляем только те классы, чья средняя позиция равна минимальной
SELECT 
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cl.country AS car_country,
    cp.total_races
FROM CarStats cs
JOIN Classes cl ON cs.car_class = cl.class
JOIN ClassPerformances cp ON cs.car_class = cp.class
JOIN MinClassAvg mca ON cp.class_avg_position = mca.min_val
ORDER BY cs.car_name ASC;
