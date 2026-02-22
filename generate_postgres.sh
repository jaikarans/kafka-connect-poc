#!/usr/bin/env bash

HOST=localhost
PORT=5432
DB=user_db
USER=userdbadmin
PASS=userdbadmin

export PGPASSWORD=$PASS

psql -h $LOCALHOST -

psql -h $HOST -p $PORT -U $USER -d $DB -c \
"CREATE TABLE users (id SERIAL PRIMARY KEY, name VARCHAR(100) NOT NULL, email VARCHAR(150) UNIQUE NOT NULL, age INT CHECK (age >= 0));"


COUNT=100   # number of rows

for i in $(seq 1 $COUNT); do
  NAME="user_$RANDOM"
  EMAIL="user_$RANDOM@test.com"
  AGE=$((18 + RANDOM % 50))
  echo $NAME $EMAIL $AGE

  psql -h $HOST -p $PORT -U $USER -d $DB -c \
  "INSERT INTO users(name,email,age) VALUES('$NAME','$EMAIL',$AGE);"
done

echo "Inserted $COUNT rows"
