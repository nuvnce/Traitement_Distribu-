from pyspark.sql import SparkSession

spark = (SparkSession.builder
         .appName("MongoToHDFS")
         .getOrCreate())

df = (spark.read
      .format("mongodb")
      .option("connection.uri","mongodb://mongo:27017")
      .option("database","company")
      .option("collection","projects")
      .load())

df.write.mode("overwrite").parquet("hdfs://namenode:9000/bronze/mongo_projects")
print("OK: écrit sur HDFS /bronze/mongo_projects")
spark.stop()
