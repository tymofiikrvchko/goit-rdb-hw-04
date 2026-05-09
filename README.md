# goit-rdb-hw-04

Домашнє завдання до теми 4.

## Файли

- `01_library_management.sql` - створення бази `LibraryManagement`, таблиць і тестових даних.
- `02_topic3_schema.sql` - створення таблиць для CSV-датасету з теми 3.
- `03_joins_queries.sql` - запити з `JOIN`, `COUNT`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`, `OFFSET`.
- `05_joins_queries_qualified.sql` - ті самі запити з повними назвами таблиць.
- `answers.md` - відповіді до пункту 4.
- `screenshots` - скриншоти виконання.

## CSV-файли

Дані знаходяться тут:

`C:\Users\tima2\Documents\Jobs\projects\VScode\csv_dataset`

Після запуску `02_topic3_schema.sql` потрібно імпортувати CSV у такому порядку:

1. `categories.csv`
2. `customers.csv`
3. `employees.csv`
4. `shippers.csv`
5. `suppliers.csv`
6. `products.csv`
7. `orders.csv`
8. `order_details.csv`

У MySQL Workbench: правою кнопкою по базі `goit_rdb_hw_03` -> `Table Data Import Wizard`.

## Скриншоти

Рекомендовані назви:

- `p1_library_tables.png`
- `p2_library_test_data.png`
- `p3_join_all_tables.png`
- `p4_1_inner_join_count.png`
- `p4_2_left_join_count.png`
- `p4_3_employee_filter.png`
- `p4_4_group_by_category.png`
- `p4_5_having_avg_quantity.png`
- `p4_6_order_by_rows_count.png`
- `p4_7_limit_offset.png`
