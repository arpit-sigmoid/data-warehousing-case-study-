graph LR
    %% Airflow Orchestrator
    subgraph Airflow [Airflow Orchestrator]
        direction TB
        AF[DAG: Data Pipeline Schedule]
    end

    %% Source System
    subgraph Source [SOURCE: MYSQL]
        S1[orders]
        S2[order_items]
    end

    %% Raw Zone
    subgraph Raw [RAW ZONE - S3]
        R1[orders]
        R2[order_items]
        R3[customer]
        R4[product]
        R5[inventory]
        R6[vendor]
    end

    %% Databricks Medallion
    subgraph Databricks [DATABRICKS - MEDALLION]
        direction TB
        B1[Bronze Layer] --> B2[Silver Layer] --> B3[Gold Layer]
    end

    %% Gold Zone S3
    subgraph GoldS3 [GOLD ZONE - S3]
        G1[Gold Files: Parquet/Delta]
    end

    %% Serving Snowflake
    subgraph Serving [SERVING - SNOWFLAKE]
        direction TB
        SV1[Materialised Views] --> SV2[SQL Queries]
    end

    %% Dashboard
    subgraph Dashboard [DASHBOARD]
        D1[Streamlit App]
    end

    %% Connections with Airflow triggers
    Source -- "IMPORT" --> Raw
    Raw -- "INGEST" --> Databricks
    Databricks -- "WRITE" --> GoldS3
    GoldS3 -- "LOAD" --> Serving
    Serving -- "VISUALISE" --> Dashboard

    %% Airflow Control Lines (Optional visual links)
    AF -.-> Source
    AF -.-> Databricks
    AF -.-> Serving
