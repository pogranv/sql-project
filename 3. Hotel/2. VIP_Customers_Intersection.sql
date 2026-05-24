-- Пересечь списки активных клиентов и клиентов с большими тратами

WITH ActiveCustomers AS (
    -- Больше 2 бронирований и больше 1 уникального отеля
    SELECT 
        c.ID_customer, 
        c.name, 
        COUNT(b.ID_booking) AS total_bookings,
        COUNT(DISTINCT h.ID_hotel) AS unique_hotels,
        SUM(r.price) AS total_spent
    FROM Customer c
    JOIN Booking b ON c.ID_customer = b.ID_customer
    JOIN Room r ON b.ID_room = r.ID_room
    JOIN Hotel h ON r.ID_hotel = h.ID_hotel
    GROUP BY c.ID_customer, c.name
    HAVING COUNT(b.ID_booking) > 2 AND COUNT(DISTINCT h.ID_hotel) > 1
),
HighSpenders AS (
    -- Потратили более 500 долларов (сумма стоимости всех их броней)
    SELECT 
        c.ID_customer, 
        c.name, 
        SUM(r.price) AS total_spent,
        COUNT(b.ID_booking) AS total_bookings
    FROM Customer c
    JOIN Booking b ON c.ID_customer = b.ID_customer
    JOIN Room r ON b.ID_room = r.ID_room
    GROUP BY c.ID_customer, c.name
    HAVING SUM(r.price) > 500
)
-- Объединяем оба условия с помощью INNER JOIN (пересечение)
SELECT 
    ac.ID_customer, 
    ac.name, 
    ac.total_bookings, 
    ac.total_spent, 
    ac.unique_hotels
FROM ActiveCustomers ac
JOIN HighSpenders hs ON ac.ID_customer = hs.ID_customer
ORDER BY ac.total_spent ASC;
