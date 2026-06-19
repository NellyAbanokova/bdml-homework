# Big Data & ML Pipeline

## Описание проекта

Проект реализует полный аналитический pipeline:

**PostgreSQL → ETL → MinIO → JupyterHub → Data Marts → ML → Superset**

Решение включает загрузку исходных SQL-данных в PostgreSQL, выгрузку данных в MinIO в формате partitioned parquet, подготовку аналитических витрин, ML-модели и BI-дашборды в Superset.

## Стек

* Docker / Docker Compose
* PostgreSQL
* MinIO
* JupyterHub
* Python, pandas, scikit-learn
* Apache Superset

## Структура проекта

```text
bdml-homework/
├── docker-compose.yml
├── docker/
├── sql/
├── notebooks/
│   ├── 01_etl_postgres_to_minio.ipynb
│   └── 02_processing_marts_ml.ipynb
├── screenshots/
├── .gitignore
└── README.md
```

## Запуск

```bash
docker compose up -d --build
```

## Сервисы

| Сервис     | URL / параметры                                                     |
| ---------- | ------------------------------------------------------------------- |
| PostgreSQL | `localhost:5432`, db: `bdml`, user: `bdml`, password: `bdml`        |
| MinIO      | `http://localhost:9001`, user: `minioadmin`, password: `minioadmin` |
| JupyterHub | `http://localhost:8000`, user: `student`, password: `student`       |
| Superset   | `http://localhost:8088`, user: `admin`, password: `admin`           |

Для подключения Superset к PostgreSQL используется:

```text
postgresql+psycopg2://bdml:bdml@postgres:5432/bdml
```

## Pipeline

1. PostgreSQL инициализируется SQL-скриптами из папки `sql/`.
2. `01_etl_postgres_to_minio.ipynb` выгружает данные из PostgreSQL в MinIO.
3. Данные сохраняются в MinIO в формате partitioned parquet.
4. `02_processing_marts_ml.ipynb` выполняет очистку, агрегации, feature engineering и ML.
5. Итоговые витрины записываются обратно в PostgreSQL.
6. Superset строит дашборды по готовым витринам.

## Основные витрины

* `mart_production_daily` — добыча по дням
* `mart_production_well_kpi` — KPI по скважинам
* `mart_pressure_debit_heatmap` — давление vs дебит
* `mart_model_predictions` — факт и прогноз дебита
* `mart_model_metrics` — метрики ML-модели
* `mart_anomalies` — аномалии оборудования
* `mart_failure_risk` — риск отказа насосов
* `mart_logistics_shipments` — поставки и маршруты
* `mart_logistics_delay_weather` — задержки по погоде
* `mart_logistics_driver_kpi` — KPI водителей

## ML

В проекте реализованы:

* прогноз суточного дебита скважин;
* модель: `RandomForestRegressor`;
* метрики: `MAE`, `RMSE`, `R2`;
* поиск аномалий оборудования через `z-score` и `IsolationForest`;
* оценка риска отказа оборудования через `RandomForestClassifier`.

## Superset Dashboards

Созданы 4 дашборда:

1. **Production Analytics**

   * добыча по времени;
   * топ скважин;
   * heatmap давления и дебита.

2. **ML Forecast**

   * Actual vs Predicted;
   * ошибка модели по времени;
   * таблица метрик.

3. **Equipment Failures**

   * аномалии по времени;
   * вибрация оборудования;
   * risk score по насосам.

4. **Logistics Analytics**

   * задержки по погоде;
   * стоимость vs расстояние;
   * KPI водителей.

Скриншоты дашбордов находятся в папке `screenshots/`.

## Результат

Реализован воспроизводимый end-to-end pipeline для Big Data & ML задачи: от загрузки исходных данных и хранения в MinIO до построения аналитических витрин, ML-моделей и BI-визуализаций в Superset.
