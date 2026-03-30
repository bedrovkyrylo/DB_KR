DROP TABLE IF EXISTS table_ CASCADE;
DROP TABLE IF EXISTS client CASCADE;
DROP TABLE IF EXISTS order_ CASCADE;
DROP TABLE IF EXISTS menu_item CASCADE;
DROP TABLE IF EXISTS order_item CASCADE;
DROP TYPE IF EXISTS status_ CASCADE;

DO $$
BEGIN
	IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'location_') THEN
        create type location_ as enum ('Зала', 'Двір', 'Другий поверх');
    END IF;
END$$;

create table if not exists table_
(
    table_id 		serial primary key,
    capacity    	Int NOT NULL,
    table_location  location_
);


create table if not exists client
(
    client_id    serial primary key,
	table_id	 int references table_ (table_id),
    name   		 varchar(120)        NOT NULL,
    phone_number char(12)           NOT NULL,
    email        varchar(60) unique NOT NULL
);

DO $$
BEGIN
	IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'status_') THEN
        create type status_ as enum ('Прийнято', 'Готується', 'Закрито', 'Готово');
    END IF;
END$$;

create table if not exists order_
(
	table_id   int references table_ (table_id),
    order_id   serial primary key,
    time_      timestamp not null,
    status 	   status_
);

DO $$
BEGIN
	IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'category_') THEN
        create type category_ as enum ('Піца', 'Паста', 'Напої');
    END IF;
END$$;


create table if not exists menu_item
(
    name         	 Varchar(60) PRIMARY KEY,
    description      text,
    price            int NOT NULL,
    category         category_ NOT NULL
);

create table if not exists order_item
(
	order_id         int references order_ (order_id),
	name         	 Varchar(60) references menu_item (name),
    primary key (order_id, name),
	quantity         Int NOT NULL
);


TRUNCATE TABLE client RESTART IDENTITY CASCADE;
TRUNCATE TABLE table_ RESTART IDENTITY CASCADE;
TRUNCATE TABLE order_ RESTART IDENTITY CASCADE;
TRUNCATE TABLE menu_item RESTART IDENTITY CASCADE;
TRUNCATE TABLE order_item RESTART IDENTITY CASCADE;

INSERT INTO table_ (capacity, table_location) VALUES 
(2, 'Зала'),
(3, 'Зала'),
(5, 'Зала'),
(1, 'Зала'),
(2, 'Зала'),
(4, 'Зала'),
(5, 'Двір'),
(3, 'Двір'),
(2, 'Двір'),
(1, 'Двір'),
(5, 'Двір'),
(6, 'Двір'),
(3, 'Другий поверх'),
(5, 'Другий поверх'),
(5, 'Другий поверх'),
(1, 'Другий поверх');


INSERT INTO client (name, table_id,  phone_number, email) VALUES 
('Іван', 1, '380501234333', 'Iva33321@email.com'),
('Марія', 1, '380502345632', 'MriyaMariya@email.com'),
('Богдан', 3, '380501246565', 'BogdanBogdan3@email.com'),
('Олег', 13, '380501486947', 'olegborysov@email.com'),
('Дмитро', 3, '380501238997', 'dmitryyy@email.com'),
('Дарина', 7, '380633234564', 'dar1999@email.com');

INSERT INTO order_ (table_id, time_, status) VALUES 
(1, '2026-02-03 12:14:22', 'Закрито'),
(3, '2026-02-05 13:25:41', 'Закрито'),
(5, '2026-02-07 18:40:15', 'Закрито'),
(7, '2026-02-09 19:05:33', 'Закрито'),
(2, '2026-02-11 11:22:10', 'Закрито'),
(4, '2026-02-14 14:18:27', 'Закрито'),
(2, '2026-02-16 20:31:44', 'Закрито'),
(8, '2026-02-18 17:09:58', 'Закрито'),
(10, '2026-02-20 15:47:12', 'Закрито'),
(12, '2026-02-22 21:03:36', 'Закрито'),
(14, '2026-02-24 13:56:49', 'Закрито'),
(16, '2026-02-27 18:11:05', 'Закрито'),
(1, '2026-03-02 12:45:17', 'Закрито'),
(3, '2026-03-04 16:28:39', 'Закрито'),
(5, '2026-03-06 19:14:08', 'Закрито'),
(7, '2026-03-08 20:02:51', 'Закрито'),
(9, '2026-03-10 13:37:24', 'Закрито'),
(11, '2026-03-12 14:50:42', 'Закрито'),
(13, '2026-03-15 18:22:19', 'Закрито'),
(15, '2026-03-17 21:16:03', 'Закрито'),
(2, '2026-03-20 11:41:55', 'Закрито'),
(4, '2026-03-22 15:09:28', 'Закрито'),
(5, '2026-03-24 17:33:47', 'Закрито'),
(8, '2026-03-27 19:58:11', 'Закрито'),
(1, '2026-03-30 14:25:11', 'Готується'),
(1, '2026-03-30 14:30:12', 'Прийнято'),
(3, '2026-03-30 14:21:31', 'Готується'),
(3, '2026-03-30 13:40:15', 'Готово'),
(7, '2026-03-30 13:51:43', 'Закрито'),
(7, '2026-03-30 13:54:56', 'Закрито'),
(13, '2026-03-30 14:22:32', 'Прийнято'),
(1, '2026-03-30 14:12:22', 'Готово'),
(3, '2026-03-30 14:05:17', 'Готується');

INSERT INTO menu_item (name, description, price, category) VALUES 
('Гавайська', 'Піца з ананасами та шинкою', 175, 'Піца'),
('Діабло', 'Гостра піца з салямі та перцем чилі', 185, 'Піца'),
('Маргарита', 'Класична піца з томатами і сиром', 150, 'Піца'),
('Пепероні', 'Піца з томатами і ковбасою', 190, 'Піца'),
('4 Сири', 'Сирна піца', 160, 'Піца'),
('Карбонара', 'Паста з беконом і вершковим соусом', 167, 'Паста'),
('Песто', 'Паста з соусом песто та пармезаном', 165, 'Паста'),
('Тальятеле з грибами', 'Паста з грибами у вершковому соусі', 170, 'Паста'),
('Альфредо', 'Паста з куркою і вершковим соусом', 155, 'Паста'),
('Болоньєзе', 'Паста з томатним соусом', 150, 'Паста'),
('Кола', NULL, 50, 'Напої'),
('Вода', NULL, 30, 'Напої'),
('Лимонад', 'Домашній лимонад', 60, 'Напої');

INSERT INTO order_item (order_id, name, quantity) VALUES 
(2, 'Пепероні', 1),
(2, 'Вода', 2),
(3, '4 Сири', 1),
(3, 'Діабло', 1),
(4, 'Альфредо', 2),
(5, 'Болоньєзе', 1),
(5, 'Кола', 2),
(6, 'Маргарита', 1),
(7, 'Пепероні', 2),
(7, 'Вода', 1),
(8, 'Карбонара', 1),
(9, '4 Сири', 2),
(9, 'Кола', 1),
(10, 'Тальятеле з грибами', 2),
(10, 'Кола', 2),
(11, 'Карбонара', 1),
(11, 'Вода', 1),
(12, 'Пепероні', 2),
(12, 'Кола', 1),
(13, 'Альфредо', 1),
(13, 'Лимонад', 2),
(14, '4 Сири', 1),
(14, 'Кола', 1),
(15, 'Тальятеле з грибами', 2),
(16, 'Маргарита', 1),
(16, 'Вода', 1),
(17, 'Пепероні', 1),
(17, 'Лимонад', 2),
(18, 'Карбонара', 2),
(19, '4 Сири', 1),
(19, 'Вода', 1),
(20, 'Альфредо', 2),
(20, 'Кола', 1),
(21, 'Болоньєзе', 1),
(21, 'Вода', 2),
(22, 'Маргарита', 1),
(22, 'Лимонад', 1),
(23, 'Песто', 2),
(24, 'Тальятеле з грибами', 1),
(24, 'Вода', 1),
(25, '4 Сири', 2),
(25, 'Кола', 2),
(26, 'Альфредо', 1),
(27, 'Болоньєзе', 2),
(27, 'Діабло', 1),
(28, 'Маргарита', 2),
(28, 'Кола', 1),
(29, 'Пепероні', 1),
(29, 'Лимонад', 2),
(30, 'Тальятеле з грибами', 2),
(30, 'Кола', 1),
(31, 'Песто', 1),
(31, 'Вода', 1),
(32, 'Альфредо', 2),
(32, 'Кола', 2),
(33, 'Гавайська', 1),
(33, 'Вода', 1);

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