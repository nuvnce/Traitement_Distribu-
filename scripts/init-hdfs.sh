#!/usr/bin/env bash
set -euo pipefail

docker exec namenode hdfs dfs -mkdir -p /data/input
docker exec namenode hdfs dfs -mkdir -p /data/output

# write sample file next to this script (portable on Windows and Linux)
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmpfile="$script_dir/sample.csv"

cat > "$tmpfile" <<'CSV'
id,client,age,ville,montant
1,Alice,29,Lome,1200
2,Bob,41,Kara,800
3,Chloe,35,Sokode,1500
4,David,28,Atakpame,400
CSV

# copy the file from the host filesystem into the namenode container
docker cp "$tmpfile" namenode:/tmp/sample.csv
docker exec namenode hdfs dfs -put -f /tmp/sample.csv /data/input/sample.csv
docker exec namenode hdfs dfs -ls -R /data
