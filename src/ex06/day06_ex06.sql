CREATE SEQUENCE seq_person_discounts START WITH 1; -- создаем последовательность с начальным значением 1
ALTER TABLE person_discounts ALTER COLUMN id
    SET DEFAULT NEXTVAL('seq_person_discounts'); -- установим значение по умолчанию ддля поля ид, чтобы оно автоматически получало значение из указанной последовательности
    SELECT SETVAL('seq_person_discounts', (SELECT COUNT(*)+1 FROM person_discounts)); -- установим текущее значение последовательности на количество строк в таблице + 1, чтобы не было конфликта с существующими значения и была обеспечена уникальность следующих значений последовательности
/*создадим последовательность, которая генерирует уникальные
значения для поля ид в таблице скидки_персон, т.е. это поле
будет автоматические получать значения из последовательности
при вставке новых записей в таблице, также код устанавилавает текущее
значение последовательности, что оно соответствовало количеству
строк в таблице + 1*/
-- если что-то пойдет не так, удаление
/*ALTER TABLE person_discounts -- сбрасываем зависимость
ALTER COLUMN id
DROP DEFAULT;
DROP SEQUENCE IF EXISTS seq_person_discounts;*/
-- Проверим, что последовательность создана
-- SELECT * FROM pg_sequences WHERE schemaname = 'public' AND sequencename = 'seq_person_discounts';
-- записи для проверки работоспособности
-- INSERT INTO person_discounts (person_id, pizzeria_id, discount) VALUES (1, 1, 10);
-- INSERT INTO person_discounts (person_id, pizzeria_id, discount) VALUES (2, 2, 20);
-- INSERT INTO person_discounts (person_id, pizzeria_id, discount) VALUES (3, 1, 30);
-- SELECT * FROM person_discounts;
-- SELECT currval('seq_person_discounts');
-- SELECT nextval('seq_person_discounts');
-- удаление
/*DELETE FROM person_discounts
WHERE id IN (
    SELECT id FROM person_discounts
    WHERE (person_id = 1 AND pizzeria_id = 1 AND discount = 10)
    OR (person_id = 2 AND pizzeria_id = 2 AND discount = 20)
    OR (person_id = 3 AND pizzeria_id = 1 AND discount = 30)
);*/