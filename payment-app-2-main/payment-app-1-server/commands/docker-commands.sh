docker run -p 5432:5432 \
-e POSTGRES_USER_FILE=/run/secrets/postgres-user \
-e POSTGRES_PASSWORD_FILE=/run/secrets/postgres-pwd \
-e POSTGRES_DB_FILE=/run/secrets/postgres-db \
--mount type=bind,src=./creds,dst=/run/secrets,ro \
--volume postgres-data:/var/lib/postgresql \
--rm \
--name postgresql \
postgres:18.1