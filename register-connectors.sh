# Register the postgres source to connect
curl -X POST -H "Content-Type: application/json" --data @connectors/postgres-source.json http://localhost:8083/connectors


# Register the mysql sink to connector
curl -X POST -H "Content-Type: application/json" --data @connectors/mysql-sink.json http://localhost:8083/connectors

# check status
curl http://localhost:8083/connectors/postgres-source/status | jq

curl http://localhost:8083/connectors/mysql-sink/status | jq

