#!/usr/bin/env bash

set -euo pipefail

CLUSTER_ID=$1
DATABASE=$2
DB_USER=$3
PROFILE=$4
REGION=${5:-us-east-1}

echo "Initializing TICKIT schema..."

for file in $(ls ../sql/ddl/*.sql | sort); do
  SQL=$(<"$file")
  ../src/run-sql.sh $CLUSTER_ID $DATABASE $DB_USER $PROFILE "$SQL"
done

echo "Copying data to TICKIT tables..."
while IFS=',' read -r table s3_path delim timeformat; do
    SQL=$(sed \
        -e "s;{table};${table};g" \
        -e "s;{s3_path};${s3_path};g" \
        -e "s;{delim};${delim};g" \
        -e "s;{timeformat};${timeformat};g" \
        "../sql/templates/load-template.sql"
    )

    ../src/run-sql.sh $CLUSTER_ID $DATABASE $DB_USER $PROFILE "$SQL"
done < ../sql/templates/tickit-paths.txt

echo "Done."