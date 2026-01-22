ALTER TABLE person_discounts 
    ADD CONSTRAINT ch_nn_person_id -- присваиваем имя ограничению
    CHECK (person_id IS NOT NULL); -- запрещаем значения нулл в указанных столбцах
ALTER TABLE person_discounts 
    ADD CONSTRAINT ch_nn_pizzeria_id 
    CHECK (pizzeria_id IS NOT NULL);
ALTER TABLE person_discounts 
    ADD CONSTRAINT ch_nn_discount 
    CHECK (discount IS NOT NULL);
ALTER TABLE person_discounts 
    ALTER COLUMN discount SET DEFAULT 0; -- устанавливаем значение по умолчанию для скидки, если оно не указано при вставке, то будет установлено 0
ALTER TABLE person_discounts 
    ADD CONSTRAINT ch_range_discount 
    CHECK (discount BETWEEN 0 AND 100); -- гарантируем, что значение скидки будет в диапазоне 0-100%
/*добавим важные ограничения (constainits) и установим
значения по умолчению, чтобы обеспечить целостность данных
и чтобы они соответствовали определенным условиям*/
-- ALTER TABLE для изменения структуры (добавления, изменения, удаления столбцов, установки или удаления ограничений) существующей таблицы
-- CONSTRAINT - само правило ограничение
-- CHECK - уже непосредственно проверяет ограничение и отклоняет данные, которые не соответствую условию
-- на случай если, что-то пойдет не так, удаление правила
-- ALTER TABLE person_discounts DROP CONSTRAINT ch_nn_person_id;
