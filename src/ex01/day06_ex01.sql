WITH temp AS ( -- создадим временную таблицу с информацией о меню и идентификаторах пиццерий, она понадобится нам для сопоставления заказов людей с соответствующими пиццериями
    SELECT menu.id AS menu_id, pizzeria_id
    FROM menu
    JOIN pizzeria ON menu.pizzeria_id = pizzeria_id
    GROUP BY pizzeria_id, menu_id -- сгруппируем данные по результатам, чтобы получить уникальные пары
)
INSERT INTO person_discounts(id, person_id, pizzeria_id, discount) -- вставим данные в таблицу скидки персон
SELECT ROW_NUMBER() OVER() AS id, person_id, pizzeria_id, --с помощью оконной функции row_number over (нумерация по всем строкам) сгенируем уникальные ид для каждой записи
( -- а из таблицы заказов подтянем ид персон и пиццерий
    CASE -- посчитаем количество заказов для каждого человека и на основе этих данныех установим скидку
        WHEN COUNT(person_order.person_id) = 1 THEN 10.5
        WHEN COUNT(person_order.person_id) = 2 THEN 22
        ELSE 30
    END
) AS discount
FROM person_order -- объедими данные из таблицы заказы персон с временной таблицей
JOIN temp ON temp.menu_id = person_order.menu_id
GROUP BY person_order.person_id, temp.pizzeria_id -- сгруппируем результаты чтобы получить одну запись для каждого сочетания ид персоны и ид пиццерии
ORDER BY person_id; -- отсортируем их
/*вставим новые записи в таблицу скидки_персон на основе
данных о заказах из таблицы заказы персон и рассчитаем
персональные скидки для людей, в зависимости от количества
их заказов в разных пиццериях*/