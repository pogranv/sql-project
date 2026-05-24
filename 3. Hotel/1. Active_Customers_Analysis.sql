-- Найти клиентов, с > 2 бронирований в разных отелях, посчитать среднее время пребывания

SELECT 
    c.name, 
    c.email, 
    c.phone, 
    COUNT(b.ID_booking) AS total_bookings,
    -- Объединяем названия уникальных отелей через запятую с пробелом
    STRING_AGG(DISTINCT h.name, ', ' ORDER BY h.name) AS visited_hotels,
    -- Вычисляем среднюю длительность пребывания и приводим к нужному формату (4 знака)
    CAST(AVG(b.check_out_date - b.check_in_date) AS NUMERIC(10, 4)) AS average_stay
FROM Customer c
JOIN Booking b ON c.ID_customer = b.ID_customer
JOIN Room r ON b.ID_room = r.ID_room
JOIN Hotel h ON r.ID_hotel = h.ID_hotel
GROUP BY c.ID_customer, c.name, c.email, c.phone
-- Фильтр: больше 2 бронирований всего и больше 1 уникального отеля
HAVING COUNT(b.ID_booking) > 2 
   AND COUNT(DISTINCT h.ID_hotel) > 1
ORDER BY total_bookings DESC;
