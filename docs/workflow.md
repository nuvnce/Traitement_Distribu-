# 📊 Diagramme de Workflow – Projet Big Data Exam

Ce diagramme illustre le **pipeline complet** de notre projet, depuis la collecte des données dans **MongoDB**, leur traitement dans **HDFS** avec **Pig** et **Spark**, jusqu’à leur restitution dans **Streamlit**.

```mermaid
flowchart TD

    %% --- Sources de données ---
    A[MongoDB <br/>(Raw Data)]:::source

    %% --- HDFS Layer ---
    B[HDFS <br/>(Bronze Layer)]:::storage
    C[HDFS <br/>(Silver/Gold Layer)]:::storage

    %% --- Traitements ---
    D[Pig <br/>(Exploration & Pré-traitement)]:::process
    E[Spark <br/>(ETL & Transformation)]:::process

    %% --- Base analytique ---
    F[MongoDB <br/>(Analytics DB)]:::source

    %% --- Visualisation ---
    G[Streamlit <br/>(Visualisation & Dashboard)]:::viz

    %% --- Flux de données ---
    A -->|Ingestion via Spark| B
    B -->|Analyse & Exploration| D
    B -->|Transformations| E
    D --> C
    E --> C
    C -->|Export & Résultats| F
    F -->|Requêtes REST/API| G

    %% --- Styles ---
    classDef source fill:#6fb1fc,stroke:#0a3d62,stroke-width:2px,color:#fff
    classDef storage fill:#82ccdd,stroke:#0a3d62,stroke-width:2px,color:#fff
    classDef process fill:#60a3bc,stroke:#0a3d62,stroke-width:2px,color:#fff
    classDef viz fill:#78e08f,stroke:#079992,stroke-width:2px,color:#fff
