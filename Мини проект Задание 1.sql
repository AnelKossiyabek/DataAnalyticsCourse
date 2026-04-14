# Задание №1
CREATE DATABASE users_adverts;

DROP DATABASE users_adverts; 

CREATE TABLE users(
date DATE,
user_id VARCHAR(50),
view_adverts INT
);

select * from users;

#1
SELECT COUNT(DISTINCT user_id) FROM users
WHERE date BETWEEN 2023-11-07 AND 2023-11-15;

#2
SELECT user_id, view_adverts FROM users
ORDER BY view_adverts DESC
LIMIT 1;

#3
SELECT date, AVG(view_adverts) AS avg_view, COUNT(DISTINCT user_id) AS unic_id FROM users
GROUP BY date
HAVING COUNT(DISTINCT user_id) > 500
ORDER BY AVG(view_adverts) DESC 
LIMIT 1;

#4
SELECT user_id, DATEDIFF(MAX(date), MIN(date)) AS LT FROM users
GROUP BY user_id
ORDER BY LT DESC;

#5
SELECT user_id, AVG(view_adverts) AS avg_view, COUNT(DISTINCT date)  AS unic_days FROM users
GROUP BY user_id
HAVING unic_days >= 5
ORDER BY avg_view DESC
LIMIT 1;
