# План: поддержка Firebird в Insert Benchmark

Дата: 2026-12-11. База: `origin/master`, коммит `e1ba3d9e`.

## 0. Статус

Шаги 1–6 сделаны. Код: `master` форка IBSurgeon, коммит `876d3e47`. Проверка шла на лабораторном Linux-хосте.

| Проверка (малые объёмы) | Итог |
|---|---|
| Firebird 5.0, Batch API, 1 клиент, 1 млн строк | Все шаги прошли |
| Firebird 5.0, Batch API, 4 клиента, Forced Writes = ON | Все шаги прошли |
| Firebird 5.0 и 3.0, `EXECUTE BLOCK` | Все шаги прошли |
| Firebird 4.0, Batch API | Все шаги прошли |
| 8 клиентов: параллельные DDL, вставка и удаление (только `iibench.py`) | Число строк сходится |
| Postgres 16 до и после изменений | Скорость `l.i1` одинакова |

Изменения относительно плана:

- `fork` после подключения в родителе работает. Отдельный процесс для настройки не понадобился.
- `fbclient` перехватывает SIGTERM. После подключения возвращается обработчик по умолчанию.
- В исходном коде найдено и исправлено зависание при завершении (все СУБД).
- `ra1.sh` не изменён: это личный список запусков автора. Команда запуска есть в README.
- Чтение строк переделано: `iibench.py` вызывает `fbclient` напрямую. CPU клиента на один запрос `market`: 636 → 174 мкс, qps 935 → 2 643 (лабораторный хост).
- Полные прогоны на DigitalOcean сделаны 2026-12-14: `results/do-261214/README.md`.
- **Открыто:** запросы по диапазону в Firebird тратят в ~18 раз больше CPU, чем в Postgres. Причина не найдена.

## 1. Цель и границы

**Цель:** `--dbms=firebird` работает на всех шагах теста: `l.i0`, `l.x`, `l.i1`, `l.i2`, `qrN`, `qpN`. Результаты можно сравнивать с Postgres и MySQL.

| Входит | Не входит |
|---|---|
| Firebird 5.0 (основная), 4.0, 3.0; HQbird тех же версий | Firebird 2.5 (нет identity) |
| Linux (весь набор скриптов) | Скрипты на Windows: нужны `vmstat`, `iostat`, `/proc` |
| `iibench.py`, `np.sh`, `iq.sh`, `dbsize.sh`, `rall1.sh`, `ra1.sh`, конфиги | `v0`, `v1`, `todo`, `mstat.py` (его вызов в `np.sh` закомментирован) |
| | Партиции: в Firebird их нет, `--num_partitions` даст ошибку |

## 2. Как устроен тест

- `rall1.sh` запускает СУБД (`ini.sh`), вызывает `iq.sh`, останавливает СУБД (`down.sh`).
- `iq.sh` выполняет шаги по порядку. На каждый шаг вызывает `np.sh`.
- `np.sh` создаёт БД, запускает N процессов `iibench.py`, собирает метрики в `o.*`.
- `iibench.py` создаёт до 5 типов процессов: генератор команд, inserter, deleter, query, HTAP.
- Выбор СУБД сделан через `if FLAGS.dbms == ...` (57 строк с `FLAGS.dbms`).
- **Опасность:** часть веток `else` считает любую неизвестную СУБД Postgres. Их надо сделать явными.

## 3. Что проверено на практике

Firebird 5.0.3 x64, Windows, TCP localhost, страница 16 КБ, Forced Writes = ON, `firebird-driver` 2.0.3.
Это короткие пробы одним клиентом. Они нужны для выбора решения и не являются результатом теста.

| Проверка | Результат | Решение |
|---|---|---|
| `INSERT ... VALUES (..),(..)` | Синтаксическая ошибка | `EXECUTE BLOCK` |
| Массовая вставка | **Batch API быстрее всех**, см. раздел 3.1 | Batch API — основной способ, `EXECUTE BLOCK` — запасной |
| Предел `EXECUTE BLOCK` | 256 INSERT проходит, 300 — ошибка `Too many Contexts` | Блоки по 200 строк в одной транзакции |
| 3 запроса по вторичным индексам | `PLAN ORDER` по нужному индексу, < 1 мс | Подсказки индекса не нужны |
| `SELECT MAX(transactionid)` | **`PLAN NATURAL`**, 67 мс на ~500 тыс. строк | Читать генератор: `gen_id(RDB$n, 0)` |
| `DELETE ... WHERE id IN (SELECT ...)` (как в Postgres) | **`PLAN NATURAL`** внешней таблицы | Не использовать |
| `DELETE ... ORDER BY transactionid ROWS n` | `PLAN ORDER` по PK | Использовать |
| 8 параллельных `RECREATE TABLE` | `deadlock / update conflicts` | Повтор с паузой |
| 8 параллельных наборов `CREATE INDEX` на разных таблицах | Без ошибок | Повтор оставить для защиты |

### 3.1. Массовая вставка

Один клиент, строк/с, медиана из 3 прогонов. Команды готовы заранее, commit входит в замер. Число строк и поле `data` проверены после каждого прогона.

| Строк на commit | Индексов | Batch API | EXECUTE BLOCK | executemany |
|---|---|---|---|---|
| 5 | 0 | **15 935** | 9 577 | 4 042 |
| 50 | 0 | **94 085** | 27 552 | 4 908 |
| 100 | 0 | **130 071** | 35 726 | 4 966 |
| 1000 | 0 | **209 152** | 37 738 | 5 035 |
| 5 | 3 | **9 865** | 6 755 | 3 408 |
| 50 | 3 | **24 885** | 15 437 | 4 489 |
| 100 | 3 | **26 718** | 17 458 | 4 344 |
| 1000 | 3 | **59 630** | 24 486 | 4 553 |

Несколько клиентов, у каждого своя таблица, 100 строк на commit, строк/с в сумме (один прогон):

| Клиентов | Индексов | Batch API | EXECUTE BLOCK |
|---|---|---|---|
| 4 | 0 | **255 337** | 79 067 |
| 8 | 0 | **139 630** | 87 464 |
| 4 | 3 | **103 549** | 51 306 |
| 8 | 3 | **112 843** | 70 100 |

- Для сравнения: цикл INSERT внутри сервера (PSQL, один commit) дал 206 473 строк/с. Batch API при 1000 строк на commit работает на том же уровне.
- Подготовка строки в Python: около 1,1 мкс для Batch API и 1,4 мкс для `EXECUTE BLOCK`. Python здесь не ограничивает скорость.
- Batch API без индексов: 8 клиентов медленнее 4. Причина не выяснена. Клиент и сервер работали на одном ноутбуке, прогоны длились около секунды. Повторить на Linux.

### 3.2. Как вставляют PostgreSQL и MariaDB

Оба получают один многострочный `INSERT ... VALUES (...),(...)` на каждый commit, обычным SQL-текстом, в режиме autocommit.
Строк на commit: 100 в `l.i0`, 50 в `l.i1` и при запросах, 5 в `l.i2`.

| | PostgreSQL | MariaDB |
|---|---|---|
| Драйвер | `psycopg2` | `MySQLdb` |
| Особый режим в тесте | `--use_prepared_insert`, скрипты его не включают | Нет. `--bulk_load` работает только для RocksDB, скрипты передают 0 |
| Bulk в самой СУБД (в тесте не используется) | `COPY FROM STDIN` | `LOAD DATA LOCAL INFILE`, array binding (10.2+) |

**Решение:**

- **Batch API — основной результат Firebird.** Многострочный `VALUES` — это одна команда и одна отправка на все строки. Batch API ближе к этому, чем `EXECUTE BLOCK` (много отдельных INSERT в одном блоке).
- **`EXECUTE BLOCK` — дополнительный результат** и единственный способ для Firebird 3.0.
- **Отличие, которое надо указать в отчёте:** Firebird с Batch API не разбирает SQL-текст с данными, PostgreSQL и MariaDB разбирают.
- **`COPY` и `LOAD DATA` не добавлять:** результаты нельзя будет сравнить с уже опубликованными.

## 4. Решения по архитектуре

1. **Драйвер:** `firebird-driver`. `fdb` устарел.
   **Вставка:** Batch API включает существующий флаг `--use_prepared_insert`, без флага работает `EXECUTE BLOCK`. Batch API требует Firebird 4.0+. В Firebird 3.0 доступен только `EXECUTE BLOCK`.
   В драйвере нет публичного метода для Batch API. Нужны `con._att.create_batch()` и внутренний `_tra`, поэтому версию драйвера надо зафиксировать (проверено на 2.0.3).
2. **Имя БД:** алиас `ib` в `databases.conf`. Тогда `--db_name=ib` в `np.sh` не меняется. DSN: `inet://host/ib`.
3. **Autocommit:** в драйвере его нет. Для INSERT и DELETE — явный `commit()` после каждой команды. Время commit входит в замер, как в Postgres.
4. **Транзакции чтения:** `READ COMMITTED`, read only, открыты весь шаг. Они не должны держать OAT. Проверить по `MON$DATABASE` на шаге 2.
5. **HTAP:** транзакция `SNAPSHOT`. Она удерживает старые версии, это и есть цель опции.
6. **fork:** родитель не должен загружать `fbclient` до `fork`. Сейчас он это делает: `create_table()` и `get_conn()` в `run_benchmark()`. Для Firebird выполнять их в отдельном дочернем процессе.
7. **Кеш между шагами:** SuperServer закрывает БД после последнего отключения и теряет кеш. Нужен `ALTER DATABASE SET LINGER TO 3600` (проверено: сервер держит файл БД открытым после отключения всех клиентов). Иначе каждый шаг стартует с холодным кешем, а Postgres и MySQL — с тёплым.
8. **Параллельное создание индексов:** по умолчанию выключено (`ParallelWorkers = 1`), как в конфигах Postgres. Отдельный конфиг — с 4 потоками.

## 5. Шаги работы

### Шаг 0. Рабочая копия (0,5 ч)

Сейчас в папке только `.git`, а в индексе — удаление всех 52 548 файлов. Причина: в `scripts/index_structures` есть имена с `:`, Windows их не допускает.
**Не делать commit в этом состоянии: он удалит весь репозиторий.**

- Вариант А (лучше): клонировать на Linux. Там же запускать тест.
- Вариант Б: sparse checkout на Windows. Способ проверен на копии, в PowerShell:

```powershell
git config core.protectNTFS false
git config core.longpaths true
git config core.autocrlf false
git sparse-checkout set --no-cone '/bench/ibench/' '/bench/conf/fb50/' '/bench/*.sh'
git reset --hard HEAD
```

`autocrlf=false` обязателен: сейчас стоит `true`, и `.sh` получат CRLF. `protectNTFS` — защитная настройка git; отключать её только для этого репозитория.

### Шаг 1. `iibench.py`: схема и загрузка (1 день)

| Место | Изменение |
|---|---|
| `ParseArgs` | Импорт `firebird.driver`; обновить список СУБД в тексте ошибки |
| `get_conn` | Ветка Firebird; `else` → явный `postgres` |
| `create_table_firebird` | `RECREATE TABLE`, `bigint generated by default as identity`, повтор при конфликте |
| `create_index_firebird` | 3 индекса, commit после каждого |
| `generate_insert_rows` | Batch API: готовый двоичный буфер (`struct.pack`, смещения из метаданных). Иначе: список блоков `EXECUTE BLOCK` по ≤ 200 строк |
| `insert_batch_fb` (новая) | Создать batch с метаданными: `timestamp`, 4 × `int`, `varchar(data_length_max)` |
| `statement_executor` | Выполнить batch или все блоки, затем один `commit()`. Для batch проверять `find_error()`. Ошибка → печать и выход |
| `run_benchmark` | Настройка в дочернем процессе; commit в ветке `initial_size` |
| `main` | Отказ для `--num_partitions`; отказ для `--use_prepared_insert` на Firebird 3.0 |

Commit: `feat: add Firebird schema and load to iibench`

### Шаг 2. `iibench.py`: запросы и удаление (1 день)

| Место | Изменение |
|---|---|
| `generate_*_query` (4 шт.) | `LIMIT n` → `ROWS n`; вариант с параметрами `?` для `--use_prepared_query` |
| `get_min_or_max_trxid` | MIN — обычный SQL; MAX — через генератор из `RDB$RELATION_FIELDS.RDB$GENERATOR_NAME` |
| `statement_maker` | `delete from T where transactionid >= X order by transactionid rows N` |
| `statement_executor` | Проверка `affected_rows` для DELETE |
| `Query`, `HtapTrx` | Ветки Firebird с транзакциями из раздела 4 |

Commit: `feat: add Firebird queries, deletes and HTAP to iibench`

### Шаг 3. Скрипты запуска (1 день)

- **`np.sh`**
  - Ветка `firebird` в выборе СУБД, создание БД через `isql`, `db_args`, `--use_prepared_query`, `--use_prepared_insert` (для 4.0+).
  - PID сервера: процесс `firebird`, не `fbguard`.
  - Метрики в конце шага: `gstat -h`, `MON$DATABASE`, `MON$IO_STATS`, `MON$RECORD_STATS`, `MON$TABLE_STATS`, `MON$MEMORY_USAGE`, `RDB$CONFIG` (4.0+), `firebird.log`.
- **`iq.sh`**
  - Функция `vac_fb`: `gfix -sweep`, `SET STATISTICS INDEX` для 4 индексов каждой таблицы, та же формула паузы, что в `vac_pg`.
  - В `end/`: `gstat -a -r` для `pi1` (аналог `pgstattuple`).
- **`dbsize.sh`**: `MON$PAGES * MON$PAGE_SIZE`.
- **`rall1.sh`, `ra1.sh`**: функция `do_fb50` и строка запуска.

Commit: `feat: run insert benchmark steps for Firebird`

### Шаг 4. Конфигурация `bench/conf/fb50/` (0,5 дня)

- `ini.sh`: очистка данных, `firebird.conf` из `conf.diff.c*`, алиас `ib`, запуск, пользователь `root`.
- `down.sh`: остановка и удаление файлов.
- После создания БД: `LINGER`, Forced Writes, sweep interval.

| Параметр | Начальное значение |
|---|---|
| `ServerMode` | `Super` |
| Размер страницы | 16384 |
| `DefaultDbCachePages` | Тот же объём, что `shared_buffers` у Postgres на этой машине |
| `WireCrypt`, `WireCompression` | `Disabled`, `false` |
| `ParallelWorkers` | 1 (второй конфиг — 4) |
| Кодировка БД | `NONE` |

Commit: `feat: add Firebird 5.0 config for insert benchmark`

### Шаг 5. Проверка (1 день)

1. **Короткий прогон** всех шагов: 1 клиент, 1 млн строк, `qr100`, `qp100`.
2. **Параллельный прогон:** 8 клиентов, 8 таблиц.
3. **Контроль:** Postgres с тем же набором параметров до и после изменений. Ветка Postgres не должна измениться.

Критерии приёмки:

- Все шаги завершились строкой `Done`, в `o.ib.*` нет ошибок.
- `COUNT(*)` равно «вставлено минус удалено» для каждой таблицы.
- Нет сообщений `delete: <n>` с неполным числом строк.
- План каждого запроса — `PLAN ORDER` или `INDEX`, нигде нет `NATURAL`.
- `OAT` растёт во время `qr`/`qp` (без HTAP).
- `o.res.*` заполнен: скорость, размер БД, CPU, IO.

### Шаг 6. Документация (0,5 дня)

Раздел Firebird в `bench/ibench/README`: установка, команды, отличия от Postgres. Commit: `docs: describe Firebird insert benchmark`

**Итого: около 5 дней** без длинных прогонов.

## 6. Риски

| Риск | Что делать |
|---|---|
| `fbclient` и `fork` на Linux не проверены: на этой машине Docker остановлен, рабочего WSL нет | Проверить первым делом на шаге 1 |
| Мусор в начале PK замедляет `MIN` и DELETE (в Postgres похожая проблема `get_actual_variable_range`) | Это предмет измерения. Не скрывать, снимать `gstat -r` |
| Sweep запускается сам во время замера | Зафиксировать sweep interval в конфиге и в отчёте |
| Конфликты DDL при N клиентах | Повтор с паузой, предел числа попыток |
| PostgreSQL и MariaDB разбирают SQL-текст с данными, Firebird с Batch API — нет | Указать в отчёте; снять также результат с `EXECUTE BLOCK` (раздел 3.2) |
| Python-клиент упирается в CPU раньше СУБД | Смотреть `client CPU` в `o.res.*` |

## 7. Нужны решения

1. **Надёжность записи.** В конфигах Postgres стоит `synchronous_commit = off`: сбой ОС теряет последние commit, но БД цела. В Firebird нет WAL. Forced Writes = ON строже, OFF слабее (сбой ОС может повредить БД).
   Рекомендация: два конфига, `c_fwon` (основной) и `c_fwoff`. В отчёте указывать режим.
2. **Где запускать.** Рекомендация: отдельная Linux-машина. Docker подходит только для отладки.
3. **Куда отдавать код.** Рекомендация: сначала форк `IBSurgeon`, затем PR в `mdcallag/mytools`. Поэтому изменения держать небольшими и в стиле автора.
