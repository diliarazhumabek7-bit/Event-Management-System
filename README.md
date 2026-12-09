# Event Management System

**CASE 18 — Event Management System (Іс-шараларды ұйымдастыру жүйесі)**

PostgreSQL негізіндегі концерттерді, конференцияларды және форумдарды басқару деректер базасы.

## Мүмкіндіктері
- Іс-шаралар, санаттар, орындар және залдарды басқару
- Қатысушыларды тіркеу және билеттерді сату
- Төлемдерді есепке алу
- Демеушілер мен демеушілік инвестицияларды тіркеу
- Қызметкерлерді іс-шараларға бекіту
- Шығындар мен кері байланысты бақылау
- ROI, билет сатылымы және демеушілер үлесі бойынша аналитика

## Қолданылатын технология
- PostgreSQL 14+
- SQL / PLpgSQL-сыз стандартты SQL
- dbdiagram.io (ER диаграммасы, DBML)

## Іске қосу реті
`psql` немесе pgAdmin арқылы файлдарды мына ретпен орындаңыз:

1. `database/01_create_tables.sql`
2. `database/02_insert_data.sql`
3. `database/03_constraints.sql`
4. `queries/` ішіндегі SQL файлдарын ретімен орындаңыз.

Мысалы:
```bash
psql -U postgres -d event_management -f database/01_create_tables.sql
psql -U postgres -d event_management -f database/02_insert_data.sql
psql -U postgres -d event_management -f database/03_constraints.sql
```

Алдымен PostgreSQL ішінде `event_management` деректер базасын жасаңыз.

## dbdiagram.io
`docs/event_management.dbml` файлының мазмұнын https://dbdiagram.io сайтына қойыңыз. Диаграмманы PNG ретінде экспорттап, қажет болса `docs/erd.png` файлын жаңартыңыз.

## Ескерту
Бұл оқу жобасына арналған демонстрациялық деректер. Төлем картасының нақты нөмірлері сақталмайды; төлемдер тек транзакция коды мен сомасы арқылы көрсетіледі.

## ER диаграммасы

Жобаның деректер қорының құрылымы:

![Event Management System ER Diagram](docs/erd.png)