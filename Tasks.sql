-- 2 прості SELECT:

-- підготувати чек для замовлення 2
SELECT name, o.quantity, m.price AS per_1_item, m.price *  o.quantity AS total
FROM order_item o
	join menu_item m USING(name)
WHERE order_id = 2;

-- знайти всі не зайняті столики
SELECT table_id, status, table_location
FROM table_ t
	left join order_ o USING(table_id)
WHERE status IS NULL OR status = 'Закрито'
ORDER BY table_id;

-- 2 INSERT запити до будь-яких таблиць

INSERT INTO menu_item (name, description, price, category)
VALUES 
	('Мохіто', 'З лаймом та льодом', 90, 'Напої'),
	('Сік', NULL, 40, 'Напої'),
	('Чай', NULL, 30, 'Напої');

INSERT INTO order_ (table_id, time_, status)
VALUES 
	(1, '2026-03-30 14:45:14', 'Прийнято');

INSERT INTO order_item (order_id, name, quantity) VALUES 
	(10, 'Чай', 1);
  
-- 2 UPDATE запити до будь-яких таблиць

UPDATE order_
SET status = 'Готується'
WHERE table_id = 1 AND status = 'Прийнято';

UPDATE client
SET phone_number = '380818281222'
WHERE client_id = 3;

-- 2 DELETE запити з будь-яких таблиць

DELETE FROM table_
WHERE table_id = 6;

DELETE FROM order_item
WHERE name = 'Альфредо';

DELETE FROM menu_item
WHERE name = 'Альфредо';

-- Обчислити загальний денний дохід за датами за останній місяць 

SELECT time_::date AS order_date, SUM(price)
FROM order_
	join order_item USING(order_id)
	join menu_item USING(name)
GROUP BY order_date
HAVING time_::date < '2026-04-01' AND time_::date > '2026-03-01'
ORDER BY order_date;

-- Знайти топ-10 найбільш популярних позицій меню 

SELECT name, COUNT(name)
FROM order_item
GROUP BY name
ORDER BY count DESC
LIMIT 10;

-- Обчислити середню вартість замовлення за часом доби (сніданок, обід, вечеря) 

SELECT '1. Сніданок' AS time_of_day, ROUND(AVG(price), 2)
FROM order_
	join order_item USING(order_id)
	join menu_item USING(name)
WHERE time_::time < '12:00:00'
GROUP BY time_of_day

UNION

SELECT '2. Обід' AS time_of_day, ROUND(AVG(price), 2)
FROM order_
	join order_item USING(order_id)
	join menu_item USING(name)
WHERE time_::time > '12:00:00' AND time_::time < '17:00:00'
GROUP BY time_of_day

UNION

SELECT '3. Вечеря' AS time_of_day, ROUND(AVG(price), 2)
FROM order_
	join order_item USING(order_id)
	join menu_item USING(name)
WHERE time_::time > '17:00:00'
GROUP BY time_of_day
ORDER BY time_of_day;

-- Визначити клієнтів з найбільшими загальними витратами (CTE)

with occupied_tables AS (
	SELECT *
	FROM table_ t 
	join client c USING(table_id)
)
SELECT ot.name, SUM(m.price)
FROM order_ o
	join order_item i USING(order_id)
	join menu_item m USING(name)
	join occupied_tables ot USING(table_id)
GROUP BY ot.name
ORDER BY SUM(m.price) DESC;