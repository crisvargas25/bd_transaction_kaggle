
docker cp bd_python.dump zetta_postgres:/tmp/
docker exec zetta_postgres pg_restore -U root -d bd_python /tmp/bd_python.dump

docker exec zetta_postgres psql -U root -d bd_python -c "SELECT COUNT(*) FROM fact_transactions;"


docker exec zetta_postgres psql -U root -d bd_python -c "
SELECT EXTRACT(YEAR FROM date) AS anio, COUNT(*) AS fraudes
FROM fact_transactions
WHERE is_fraud = 1
GROUP BY anio ORDER BY anio;
"