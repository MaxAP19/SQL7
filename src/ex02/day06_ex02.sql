SELECT -- выбираем нужные поля
    person.name,
    menu.pizza_name,
    menu.price,
    CAST(menu.price - menu.price * (person_discounts.discount/100) AS INTEGER) -- расчитаем цену пиццы со скидкой и преобразуем в целое число
    AS discount_price, -- псевдоним для результата
    pizzeria.name AS pizzeria_name
FROM person_order -- основная таблица, далее делаем нужные объединения, чтобы подтянуть информацию
JOIN menu ON menu.id = person_order.menu_id
JOIN person ON person.id = person_order.person_id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
JOIN person_discounts ON person_discounts.person_id = person_order.person_id
    AND person_discounts.pizzeria_id = pizzeria.id
ORDER BY person.name, menu.pizza_name;
/*получим инфу о заказах включая исходную цену и ценну со
скидкой примененной для каждого человека в конкретной пиццерии*/