-- Определить предпочитаемую категорию отелей для клиентов

WITH HotelCategories AS (
    -- Считаем среднюю цену номеров для каждого отеля и присваиваем вес категории
    SELECT 
        h.ID_hotel,
        h.name AS hotel_name,
        AVG(r.price) AS avg_price,
        CASE
            WHEN AVG(r.price) > 300 THEN 3 -- Дорогой
            WHEN AVG(r.price) < 175 THEN 1 -- Дешевый
            ELSE 2                         -- Средний
        END AS category_weight
    FROM Hotel h
    JOIN Room r ON h.ID_hotel = r.ID_hotel
    GROUP BY h.ID_hotel, h.name
),
CustomerVisits AS (
    -- Находим максимальный вес отеля для каждого клиента 
    -- и собираем список отелей
    SELECT 
        c.ID_customer,
        c.name AS customer_name,
        MAX(hc.category_weight) AS max_weight,
        -- Запятые идут без пробела
        STRING_AGG(DISTINCT hc.hotel_name, ',' ORDER BY hc.hotel_name) AS visited_hotels
    FROM Customer c
    JOIN Booking b ON c.ID_customer = b.ID_customer
    JOIN Room r ON b.ID_room = r.ID_room
    JOIN HotelCategories hc ON r.ID_hotel = hc.ID_hotel
    GROUP BY c.ID_customer, c.name
)
-- Возвращаем текстовые названия вместо числовых весов
SELECT 
    ID_customer,
    customer_name AS name,
    CASE 
        WHEN max_weight = 3 THEN 'Дорогой'
        WHEN max_weight = 2 THEN 'Средний'
        WHEN max_weight = 1 THEN 'Дешевый'
    END AS preferred_hotel_type,
    visited_hotels
FROM CustomerVisits
-- Сортировка: дешевые, средние, дорогие, затем по ID клиента
ORDER BY max_weight ASC, ID_customer ASC;
