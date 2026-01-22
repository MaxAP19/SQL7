COMMENT ON TABLE person_discounts IS
    'Table of records of individual discounts';
COMMENT ON COLUMN person_discounts.id IS
    'Identifier of each row';
COMMENT ON COLUMN person_discounts.person_id IS
    'Identifier of each person';
COMMENT ON COLUMN person_discounts.pizzeria_id IS
    'Identifier of each pizzeria';
COMMENT ON COLUMN person_discounts.discount IS
    'Discount amount';
/*а теперь добавим комментарии к таблице и ее столбцам,
чтобы соответствовать политике управления данными*/
-- удаление, если что-то пойдет не так
-- COMMENT ON TABLE table_name IS NULL;
-- COMMENT ON COLUMN table_name.column_name IS NULL;
-- а этим скриптом проверим, что все работает
/*SELECT
      obj_description(relfilenode, 'pg_class') AS table_comment,
      t.relname AS table_name,
      a.attname AS column_name,
      d.description AS column_comment
  FROM
      pg_class t
  JOIN
      pg_attribute a ON a.attrelid = t.oid
  LEFT JOIN
      pg_description d ON d.objoid = a.attrelid AND d.objsubid = a.attnum
 WHERE
      t.relname = 'person_discounts'
      AND a.attnum > 0
      AND NOT a.attisdropped;*/