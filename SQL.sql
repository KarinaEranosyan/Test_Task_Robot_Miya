-- 1.1) Вывести всех членов семьи, возраст которых составляет больше 50 лет. Вывести имя и возраст, отсортировав возраст по убыванию
-- Требуется вывести:
-- - Имя члена семьи
-- - Возраст члена семьи

SELECT FamilyMembers.member_name, 
    YEAR(CURDATE()) - YEAR(FamilyMembers.birthday) - 
    (DATE_FORMAT(CURDATE(), '%m%d') < DATE_FORMAT(FamilyMembers.birthday, '%m%d')) AS age
FROM FamilyMembers
WHERE 
    YEAR(CURDATE()) - YEAR(FamilyMembers.birthday) - 
    (DATE_FORMAT(CURDATE(), '%m%d') < DATE_FORMAT(FamilyMembers.birthday, '%m%d'))
    > 50
ORDER BY age DESC;


-- А теперь выведи кол-во всех членов семьи, возраст которых выше 50 лет
-- Требуется вывести:
-- 1 число - кол-во членов семьи, подходящих по условию выше

SELECT COUNT(*)
FROM FamilyMembers
WHERE (
    SELECT 
    YEAR(CURDATE()) - YEAR(FamilyMembers.birthday) - 
    (DATE_FORMAT(CURDATE(), '%m%d') < DATE_FORMAT(FamilyMembers.birthday, '%m%d') > 50));
    
    
-- 2.1) Вывести членов семьи, совершавших траты в 2006 году, отсортировав имена в алфавитном порядке
-- Требуется вывести:
-- Список имен, соблюдающих условие выше

SELECT DISTINCT FamilyMembers.member_name
FROM FamilyMembers 
LEFT JOIN Payments ON FamilyMembers.member_id = Payments.family_member
WHERE YEAR(Payments.date) = 2006
ORDER BY FamilyMembers.member_name;

-- 2.2) Вывести членов семьи, не совершавших траты в 2006 году
-- Требуется вывести:
-- Список имен, соблюдающих условие выше

SELECT DISTINCT FamilyMembers.member_name
FROM FamilyMembers 
LEFT JOIN Payments ON 
    FamilyMembers.member_id = Payments.family_member 
    AND YEAR(Payments.date) = 2006
WHERE YEAR(Payments.date) IS NULL
ORDER BY FamilyMembers.member_name;


-- 3) Вывести кол-во членов семьи, которые празднуют день рождения в том или ином месяце, посчитать % от общего кол-ва членов семьи.
-- Требуется вывести:
-- Номер месяца (1-12) (только те, что представлены в таблице)
-- Количество дней рождения, приходящихся на каждый месяц
-- Доля дней рождений в каждом месяце к общему количеству членов семьи
-- Пример:
-- Месяц - 3, кол-во членов семьи, у которых др в марте - 4, всего членов семьи - 12,доля др от общего кол-ва членов семьи - 4/12 = 33%

SELECT 
    DISTINCT MONTH(FamilyMembers.birthday) AS month,
    COUNT (*) AS birthday_count,
    COUNT (*) / (SELECT COUNT(*) FROM FamilyMembers) * 100 as 'percentage,%'
FROM FamilyMembers
GROUP BY month;


-- 4) Вывести члена семьи,  у которого была самая большая трата в 2005 году
-- Требуется вывести:
-- Сумму платежа (самая высокая)
-- Имя члена семьи (с самым высоким платежем)
-- Наименование траты

SELECT SUM(Payments.unit_price) AS total_sum,
    FamilyMembers.member_name,
    Goods.good_name
FROM Payments 
    LEFT JOIN FamilyMembers ON 
    Payments.family_member = FamilyMembers.member_id
    LEFT JOIN Goods ON 
    Payments.good = Goods.good_id
WHERE YEAR(Payments.date) = 2005
GROUP BY FamilyMembers.member_name, Goods.good_name
ORDER BY total_sum DESC 
LIMIT 1;