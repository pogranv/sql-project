-- Задача: Найти спортивные мотоциклы > 150 л.с. и дешевле $20,000

SELECT 
    v.maker, 
    m.model
FROM Vehicle v
JOIN Motorcycle m ON v.model = m.model
-- Оставляем только нужный тип, мощность и цену
WHERE m.horsepower > 150 
  AND m.price < 20000 
  AND m.type = 'Sport'
-- Сортировка по убыванию мощности
ORDER BY m.horsepower DESC;
