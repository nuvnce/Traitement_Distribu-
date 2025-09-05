#!/bin/bash
set -e

# Script d'attente pour s'assurer que le Spark master est disponible
: ${SPARK_MASTER_URL:=spark://spark-master:7077}

# Detect JAVA_HOME dynamically (distribution dependent)
if [ -z "$JAVA_HOME" ]; then
  # try common locations
  if [ -d "/usr/lib/jvm/java-11-openjdk-amd64" ]; then
    export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
  else
    # fallback: try to find java via update-alternatives or which
    JAVA_BIN=$(which java 2>/dev/null || true)
    if [ -n "$JAVA_BIN" ]; then
      # resolve symlink and go up two levels to get JAVA_HOME
      JAVA_BIN_PATH=$(readlink -f "$JAVA_BIN")
      export JAVA_HOME=$(dirname $(dirname "$JAVA_BIN_PATH"))
    fi
  fi
fi

if [ -n "$JAVA_HOME" ]; then
  export PATH=$JAVA_HOME/bin:$PATH
  echo "[entrypoint] JAVA_HOME set to $JAVA_HOME"
else
  echo "[entrypoint] WARNING: JAVA_HOME not detected; Java may not be available"
fi

# Print java version for debugging
echo "[entrypoint] java version:"
java -XshowSettings:properties -version 2>&1 | sed -n '1,5p' || true

# Extraire host et port
proto_and_rest=${SPARK_MASTER_URL#*://}
HOST=${proto_and_rest%%:*}
PORT=${proto_and_rest##*:}

# Fonction d'attente simple
wait_for_port() {
  local host=$1
  local port=$2
  local timeout=${3:-60}
  local waited=0
  echo "[entrypoint] Waiting for $host:$port (timeout ${timeout}s)"
  while ! (echo > /dev/tcp/$host/$port) 2>/dev/null; do
    sleep 1
    waited=$((waited+1))
    if [ $waited -ge $timeout ]; then
      echo "[entrypoint] Timeout waiting for $host:$port"
      return 1
    fi
  done
  echo "[entrypoint] $host:$port is available"
  return 0
}

# Busybox/netcat may not be present; use bash /dev/tcp trick (works in Debian-based images)
if ! wait_for_port $HOST $PORT 60; then
  echo "[entrypoint] Spark master unreachable, exiting"
  exit 1
fi

# Launch Streamlit
exec streamlit run app.py --server.port=8501 --server.address=0.0.0.0
