# 🚗 InDrive Ride Data Pipeline

**End-to-End Data Engineering Project | Data Maroc Bootcamp**

## 📌 Project Overview

This project consists of building an end-to-end data pipeline based on a simulated InDrive ride-hailing use case.

The objective is to ingest data from multiple sources (CSV files and a REST API), orchestrate the workflows using Apache Airflow, transform the data with SQL, and produce analytics-ready tables in PostgreSQL.

The project uses a three-layer architecture: **Raw → Staging → Mart**.

## 🏗️ Architecture



### Data Sources

- **Batch ingestion:** CSV files containing drivers, vehicles, and zones.
- **Streaming ingestion:** Ride events retrieved from the DummyJSON REST API.

> Note: DummyJSON provides shopping cart data, not real ride-hailing events. Its data is mapped to a simulated ride structure to demonstrate API ingestion and pipeline orchestration.

### Data Pipeline

**1. Raw Layer**

- Stores incoming data in its original structure.
- Loads CSV data into PostgreSQL.
- Receives API events through the streaming DAG.

**2. Staging Layer**

- Cleans and transforms raw data using SQL.
- Trims text columns.
- Removes duplicate rides.
- Filters invalid fares and rides associated with non-existent drivers.
- Prepares clean datasets for analytics.

**3. Mart Layer**

- Builds business-ready analytical tables:
  - `mart.rides`: Ride-level fact table.
  - `mart.revenue_by_zone`: Revenue and ride count by pickup zone.
  - `mart.driver_leaderboard`: Driver performance and revenue.

## ⚙️ Workflow Orchestration

Apache Airflow manages four DAGs:

| DAG           | Responsibility                                           | Schedule             |
| ------------- | -------------------------------------------------------- | -------------------- |
| `1_streaming` | Retrieves ride events from the API                       | Every minute         |
| `2_batch`     | Loads CSV files into PostgreSQL                          | Daily                |
| `3_staging`   | Waits for ingestion and executes staging transformations | Every 2 minutes      |
| `4_marts`     | Builds analytical tables                                 | Triggered by staging |

The staging DAG uses sensors to verify that batch and streaming ingestion have succeeded before starting transformations.

The marts DAG runs after staging completes.

## 🛠️ Tech Stack

- **Python** – API ingestion and data processing.
- **Apache Airflow 2.9.3** – Workflow orchestration.
- **PostgreSQL 16** – Data storage and SQL transformations.
- **Docker & Docker Compose** – Containerization and environment management.
- **SQL** – Data cleaning, joins, filtering and aggregations.
- **REST API** – Streaming data source.

## 📂 Project Structure

```text
indrive_ride_pipeline/
│
├── dags/
│   ├── batch_dag.py
│   ├── streaming_dag.py
│   ├── staging_dag.py
│   ├── marts_dag.py
│   └── db.py
│
├── data/
│   ├── drivers.csv
│   ├── vehicles.csv
│   └── zones.csv
│
├── postgres/
│   └── init.sql
│
├── sql/
│   ├── staging/
│   │   ├── drivers.sql
│   │   ├── vehicles.sql
│   │   ├── zones.sql
│   │   └── rides.sql
│   │
│   └── mart/
│       ├── rides.sql
│       ├── revenue_by_zone.sql
│       └── driver_leaderboard.sql
│
├── docker-compose.yml
└── README.md
```

## 🚀 Getting Started

### Prerequisites

- Docker Desktop
- Docker Compose
- Internet connection (for API ingestion)

### 1. Clone the repository

```bash
git clone https://github.com/aissamn12/indrive-ride-pipeline.git

cd indrive-ride-pipeline
```

### 2. Start the containers

```bash
docker compose up -d
```

### 3. Access Apache Airflow

Open:

[http://localhost:8083](http://localhost:8083)

Retrieve the generated password:

```bash
docker compose exec airflow cat /opt/airflow/standalone_admin_password.txt
```

Login:

- Username: `admin`
- Password: Generated password from the previous command.

### 4. Access PostgreSQL through Adminer

Open:

[http://localhost:8086](http://localhost:8086)

Connection details:

| Parameter | Value      |
| --------- | ---------- |
| System    | PostgreSQL |
| Server    | postgres   |
| Database  | indrive    |
| Username  | indrive    |
| Password  | indrive    |

### 5. Verify the pipeline

Run the following queries:

```sql
SELECT COUNT(*) FROM raw.rides;
SELECT COUNT(*) FROM staging.rides;
SELECT COUNT(*) FROM mart.rides;

SELECT * FROM mart.revenue_by_zone;

SELECT * FROM mart.driver_leaderboard;
```

## 💡 Key Concepts Practiced

- Batch vs. streaming ingestion.
- Airflow DAGs, operators and sensors.
- Inter-DAG dependencies and triggering.
- Raw, Staging and Mart architecture.
- SQL transformations and data modeling.
- Data quality and deduplication.
- Idempotent pipeline execution.
- Docker-based development environments.

## 🎯 Learning Outcomes

This project provided hands-on experience in designing and orchestrating a data pipeline, integrating different data sources, transforming raw data into structured datasets, and preparing analytical tables for downstream consumption.

---

**Developed as part of the Data Maroc Bootcamp.**

\#DataEngineering #ApacheAirflow #Python #PostgreSQL #Docker
