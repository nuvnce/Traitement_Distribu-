SET default_parallel 3;
raw = LOAD 'hdfs://namenode:9000/data/input/sample.csv'
      USING PigStorage(',')
      AS (id:int, client:chararray, age:int, ville:chararray, montant:int);

data = FILTER raw BY id IS NOT NULL;

grp_ville = GROUP data BY ville;
agg = FOREACH grp_ville GENERATE
        group AS ville,
        COUNT(data) AS n_clients,
        AVG(data.age) AS age_moyen,
        AVG(data.montant) AS depense_moy;

STORE agg INTO 'hdfs://namenode:9000/data/output/eda_ville'
  USING PigStorage('\t');
