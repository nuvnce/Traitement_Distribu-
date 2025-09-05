
# 🚀 BigData-Exam — Projet Big Data (HDFS, Spark, Pig, MongoDB & Streamlit)

## 📌 Introduction
Ce projet est une **stack Big Data complète orchestrée avec Docker Compose**.  
Il illustre un workflow d’ingestion, de traitement et de visualisation des données avec les briques suivantes :

- **HDFS (Hadoop Distributed File System)** : stockage distribué.  
- **YARN** : gestionnaire de ressources et exécution MapReduce.  
- **Apache Spark** : traitement distribué et connecteur MongoDB.  
- **Apache Pig** : langage de haut niveau pour exécuter des jobs MapReduce.  
- **MongoDB** : base NoSQL pour ingestion et restitution des données.  
- **Streamlit** : application interactive pour explorer les résultats.  

L’objectif est de montrer **le cycle complet** :
1. Ingestion des données MongoDB → HDFS (zone Bronze).  
2. Traitement et transformation des données (Spark, Pig).  
3. Export des résultats (zone Gold) → MongoDB.  
4. Visualisation et exploration via Streamlit.  

---

## 📂 Architecture du projet

```

bigdata-exam/
├─ conf/                     # Fichiers de configuration Hadoop / Spark
│  ├─ core-site.xml
│  ├─ hdfs-site.xml
│  ├─ yarn-site.xml
│  ├─ mapred-site.xml
│  └─ spark-defaults-mongo.conf
│
├─ jobs/                     # Scripts Spark (PySpark)
│  ├─ pyspark\_read\_mongo\_to\_hdfs.py
│  └─ pyspark\_write\_hdfs\_to\_mongo.py
│
├─ pig/                      # Scripts Pig
│  ├─ eda.pig
│  └─ mongo\_read.pig
│
├─ scripts/                  # Utilitaires & soumissions Spark
│  ├─ spark\_submit\_read.sh
│  ├─ spark\_submit\_write.sh
│  └─ seed-mongo.js
│
├─ streamlit/                # Application dynamique
│  ├─ Dockerfile
│  └─ app.py
│
├─ docker-compose.yml        # Orchestration complète
└─ README.md                 # Ce fichier

````

---

## 🐳 Services Docker

| Service           | Rôle |
|-------------------|------|
| **namenode**      | Service HDFS principal (stockage distribué). |
| **datanode1-3**   | Nœuds de données HDFS. |
| **resourcemanager** | Gestionnaire de ressources YARN. |
| **nodemanager1-3** | Exécution des conteneurs YARN. |
| **historyserver** | Suivi des jobs MapReduce terminés. |
| **spark-master**  | Master Spark (mode standalone). |
| **spark-worker-1/2** | Workers Spark reliés au master. |
| **mongo**         | Base NoSQL MongoDB avec données de test (`seed-mongo.js`). |
| **pig**           | Client Apache Pig pour lancer des jobs MapReduce. |
| **streamlit**     | Application web pour explorer les données. |

---

## ⚙️ Prérequis

- **Docker** ≥ 20.x  
- **Docker Compose** ≥ 2.x  
- 6–8 Go RAM minimum pour lancer la stack complète.  
- Connexion internet pour le premier `docker compose build` (téléchargement des images).  

---

## 🚀 Démarrage rapide

### 1. Cloner le projet
```bash
git clone https://github.com/ton-compte/bigdata-exam.git
cd bigdata-exam/stack
````

### 2. Construire les images

```bash
docker compose build --no-cache
```

### 3. Lancer la stack

```bash
docker compose up -d
```

### 4. Vérifier les conteneurs

```bash
docker ps
```

Tous les services doivent apparaître (`namenode`, `datanode*`, `spark-master`, `mongo`, `pig`, `streamlit`, etc.).

---

## 🧪 Tests de base

### Vérifier HDFS

```bash
docker exec -it namenode hdfs dfs -mkdir /test
docker exec -it namenode hdfs dfs -ls /
```

### Vérifier MongoDB

```bash
docker exec -it mongo mongosh
show dbs
use company
db.projects.find()
```

### Vérifier Pig

```bash
docker exec -it pig bash
pig --version
```

### Vérifier Spark

```bash
docker exec -it spark-master spark-submit --version
```

---

## 📊 Workflow du projet

### Étape 1 — Initialisation de MongoDB

Un script de seed est monté automatiquement : `scripts/seed-mongo.js`.
Il crée la base **company** avec une collection **projects** contenant des projets factices.

### Étape 2 — Ingestion Mongo → HDFS

Script PySpark : `jobs/pyspark_read_mongo_to_hdfs.py`
Soumission via :

```bash
bash scripts/spark_submit_read.sh
```

Résultat : données écrites en **Parquet** dans `hdfs://namenode:9000/bronze/mongo_projects`.

### Étape 3 — Traitement & transformation

* Avec **Spark** → jobs Python (statistiques, agrégations).
* Avec **Pig** → scripts `.pig` exécutés dans le conteneur Pig.

Exemple :

```bash
docker exec -it pig bash
pig -x mapreduce /pig/eda.pig
```

### Étape 4 — Export HDFS → MongoDB

Script PySpark : `jobs/pyspark_write_hdfs_to_mongo.py`
Soumission via :

```bash
bash scripts/spark_submit_write.sh
```

Résultat : données exportées vers `analytics.avg_salary_by_dept`.

### Étape 5 — Visualisation avec Streamlit

Application interactive accessible sur [http://localhost:8501](http://localhost:8501).

---

## 🧹 Nettoyage

Arrêter et supprimer les conteneurs :

```bash
docker compose down -v
```

⚠️ `-v` supprime aussi les volumes (données HDFS/Mongo).

---

## 📌 Notes importantes

* Le conteneur **Pig** utilise une image publique : `stfnltnr/hadoop-pig:3.2.0-0.17.0`.
* Le conteneur **Streamlit** est construit avec **OpenJDK 21** pour compatibilité PySpark.
* Les fichiers `spark_submit_*.sh` passent automatiquement le **MongoDB Spark Connector** (`org.mongodb.spark:mongo-spark-connector_2.12:10.4.1`).
* Vous pouvez adapter les URIs MongoDB dans `conf/spark-defaults-mongo.conf`.

---

## 👥 Auteurs

Projet réalisé dans le cadre du module **Big Data & Systèmes Distribués**.

* Étudiant : **Daniel ESSONANI**
* Encadrants : **DR. Séna APEKE**

---

## 📜 Licence

Projet académique — usage pédagogique uniquement.

