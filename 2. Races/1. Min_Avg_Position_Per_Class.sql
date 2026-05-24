WITH CarStats AS (
    -- Считаем среднюю позицию и количество гонок для каждой машины
    SELECT 
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position) AS average_position,
        COUNT(r.race) AS race_count
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.name, c.class
),
RankedCars AS (
    -- Разбиваем по классам и ранжируем по средней позиции
    SELECT 
        car_name,
        car_class,
        average_position,
        race_count,
        DENSE_RANK() OVER (PARTITION BY car_class ORDER BY average_position ASC) AS rnk
    FROM CarStats
)
-- Выводим машины, занявшие топ-1 (наименьшая позиция) в своем классе
SELECT 
    car_name, 
    car_class, 
    average_position, 
    race_count
FROM RankedCars
WHERE rnk = 1
ORDER BY average_position ASC;
