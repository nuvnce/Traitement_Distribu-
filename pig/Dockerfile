FROM openjdk:8-jdk-slim

# Installer wget, tar et Pig
RUN apt-get update && apt-get install -y wget tar curl vim && rm -rf /var/lib/apt/lists/*

# Télécharger Pig
WORKDIR /opt
RUN wget https://archive.apache.org/dist/pig/pig-0.17.0/pig-0.17.0.tar.gz \
    && tar -xzf pig-0.17.0.tar.gz \
    && mv pig-0.17.0 /opt/pig \
    && rm pig-0.17.0.tar.gz

# Variables d'environnement
ENV PIG_HOME=/opt/pig
ENV PATH=$PATH:$PIG_HOME/bin
ENV HADOOP_CONF_DIR=/scripts/conf

# Répertoire de travail
WORKDIR /scripts/pig-scripts

CMD ["/bin/bash"]
