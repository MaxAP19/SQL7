CREATE UNIQUE INDEX idx_person_discounts_unique ON person_discounts(person_id, pizzeria_id); -- создаем уникальный индекс
SET ENABLE_SEQSCAN TO OFF; -- отключаем последовательное сканирование, чтобы работало только с индексами
SELECT * FROM person_discounts WHERE person_id = 1 AND pizzeria_id = 1;
EXPLAIN ANALYZE
SELECT * FROM person_discounts WHERE person_id = 1 AND pizzeria_id = 1;
/*повысим нашу производительность - создадим уникальный индекс
на комбинации 2-х вышеуказанных столбцов, чтобы не было
дублирования пар значений этих столбцов, для оптимизации выполнения запросов.
Чтобы выводило только одну уникальную пару-человек, пиццерия*/