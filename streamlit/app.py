import os, streamlit as st
from pyspark.sql import SparkSession

st.set_page_config(page_title="Projet Big Data", layout="wide")
st.title("Exploration dynamique - Projets (Mongo → HDFS)")

spark = (SparkSession.builder
         .appName("StreamlitClient")
         .master(os.getenv("SPARK_MASTER_URL"))
         .getOrCreate())

path = os.getenv("HDFS_NN") + "/bronze/mongo_projects"
df = spark.read.parquet(path)
st.info(f"Lecture: {path}")
st.dataframe(df.limit(50).toPandas())

by_dept = df.groupBy("dept").count().orderBy("count", ascending=False)
st.bar_chart(by_dept.toPandas().set_index("dept"))

spark.stop()
