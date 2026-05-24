-- Задача: Объединить разные типы транспорта по заданным условиям в один список

SELECT 
    v.maker, 
    c.model, 
    c.horsepower, 
    c.engine_capacity, 
    'Car' AS vehicle_type -- Явное указание типа транспорта
FROM Vehicle v
JOIN Car c ON v.model = c.model
WHERE c.horsepower > 150 AND c.engine_capacity < 3 AND c.price < 35000

UNION ALL -- Используем UNION ALL, так как он работает быстрее (нет дублей между таблицами)

SELECT 
    v.maker, 
    m.model, 
    m.horsepower, 
    m.engine_capacity, 
    'Motorcycle' AS vehicle_type
FROM Vehicle v
JOIN Motorcycle m ON v.model = m.model
WHERE m.horsepower > 150 AND m.engine_capacity < 1.5 AND m.price < 20000

UNION ALL

SELECT 
    v.maker, 
    b.model, 
    NULL AS horsepower,    -- Характеристики не применимы
    NULL AS engine_capacity, 
    'Bicycle' AS vehicle_type
FROM Vehicle v
JOIN Bicycle b ON v.model = b.model
WHERE b.gear_count > 18 AND b.price < 4000
-- Пустые (NULL) значения отправляем в конец списка с помощью NULLS LAST
ORDER BY horsepower DESC NULLS LAST; 
