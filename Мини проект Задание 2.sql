# Задание №2
CREATE DATABASE mini_project; 

DROP DATABASE mini_project; 

CREATE TABLE T_TAB1(
id INT UNIQUE,
goods_type VARCHAR(100),
quantity INT, 
amount INT,
seller_name VARCHAR(20)
);

SELECT * FROM T_TAB1;

INSERT INTO T_TAB1 (id, goods_type, quantity, amount, seller_name)
VALUES (1, 'MOBILE PHONE', 2, 400000, 'MIKE');

INSERT INTO T_TAB1 (id, goods_type, quantity, amount, seller_name)
VALUES (2, 'KEYBOARD', 1, 10000, 'MIKE');

INSERT INTO T_TAB1 (id, goods_type, quantity, amount, seller_name)
VALUES (3, 'MOBILE PHONE', 1, 50000, 'JANE');

INSERT INTO T_TAB1 (id, goods_type, quantity, amount, seller_name)
VALUES (4, 'MONITOR', 1, 110000, 'JOE');

INSERT INTO T_TAB1 (id, goods_type, quantity, amount, seller_name)
VALUES (5, 'MONITOR', 2, 80000, 'JANE');

INSERT INTO T_TAB1 (id, goods_type, quantity, amount, seller_name)
VALUES (6, 'MOBILE PHONE', 1, 130000, 'JOE');

INSERT INTO T_TAB1 (id, goods_type, quantity, amount, seller_name)
VALUES (7, 'MOBILE PHONE', 1, 60000, 'ANNA');

INSERT INTO T_TAB1 (id, goods_type, quantity, amount, seller_name)
VALUES (8, 'PRINTER', 1, 90000, 'ANNA');

INSERT INTO T_TAB1 (id, goods_type, quantity, amount, seller_name)
VALUES (9, 'KEYBOARD', 2, 10000, 'ANNA');

INSERT INTO T_TAB1 (id, goods_type, quantity, amount, seller_name)
VALUES (10, 'PRINTER', 1, 80000, 'MIKE');


CREATE TABLE T_TAB2(
id INT UNIQUE,
name VARCHAR(20),
salary INT, 
age INT
);

SELECT * FROM T_TAB2;

INSERT INTO T_TAB2 (id, name, salary, age)
VALUES (1, 'ANNA', 110000, 27);

INSERT INTO T_TAB2 (id, name, salary, age)
VALUES (2, 'JANE', 80000, 25);

INSERT INTO T_TAB2 (id, name, salary, age)
VALUES (3, 'MIKE', 120000, 25);

INSERT INTO T_TAB2 (id, name, salary, age)
VALUES (4, 'JOE', 70000, 24);

INSERT INTO T_TAB2 (id, name, salary, age)
VALUES (5, 'RITA', 120000, 29);


#1
SELECT DISTINCT goods_type FROM T_TAB1;
SELECT  COUNT(DISTINCT goods_type) FROM T_TAB1;

#2
SELECT goods_type, SUM(quantity), SUM(amount) FROM T_TAB1
GROUP BY goods_type
HAVING goods_type = 'MOBILE PHONE';

#3
SELECT * FROM T_TAB2
WHERE salary > 100000;

#4
SELECT MIN(age), MAX(age), MIN(salary), MAX(salary) FROM T_TAB2;

#5
SELECT goods_type, AVG(quantity) FROM T_TAB1
GROUP BY goods_type
HAVING goods_type IN ('KEYBOARD', 'PRINTER');

#6
SELECT seller_name, SUM(amount) FROM T_TAB1
GROUP BY seller_name;

#7
SELECT t1.seller_name, t1.goods_type, t1.quantity, t1.amount, t2.salary, t2.age 
FROM T_TAB1 t1
JOIN T_TAB2 t2 ON t1.seller_name = t2.name;

#8
SELECT name, age FROM T_TAB2 t2
LEFT JOIN T_TAB1 t1 ON t2.name = t1.seller_name
WHERE t1.id IS NULL;

#9
SELECT name, salary FROM T_TAB2
WHERE age < 26;

#10
SELECT * FROM T_TAB1 t
JOIN T_TAB2 t2 ON t2.name = t.seller_name
WHERE t2.name = 'RITA';
