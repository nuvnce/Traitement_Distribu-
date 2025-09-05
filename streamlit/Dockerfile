FROM python:3.10-slim-bullseye

# Installer OpenJDK 11 (headless) pour que pyspark puisse lancer la JVM
RUN apt-get update \
	&& apt-get install -y --no-install-recommends openjdk-17-jre-headless ca-certificates \
	&& rm -rf /var/lib/apt/lists/*

# Do not hardcode JAVA_HOME here because distribution may provide a different Java version
# JAVA_HOME will be detected at container startup in entrypoint.sh

WORKDIR /app

# Installer dépendances Python
RUN pip install --no-cache-dir --timeout=1000 streamlit pandas pyarrow pyspark==3.3.0

COPY app.py /app/app.py
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

# Variables d’environnement projet
ENV SPARK_MASTER_URL=spark://spark-master:7077
ENV HDFS_NN=hdfs://namenode:9000

EXPOSE 8501

CMD ["/app/entrypoint.sh"]
