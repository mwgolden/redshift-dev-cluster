#!/usr/bin/env bash

set -euo pipefail

CLUSTER_ID=$1
DATABASE=$2
DB_USER=$3
PROFILE=$4
REGION=${5:-us-east-1}

# Anchor paths to script location
SCRIPT_PATH="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SQL_DDL_PATH="$SCRIPT_DIR/../sql/ddl"
SQL_TEMPLATE_PATH="$SCRIPT_DIR/../sql/templates"

echo "Initializing TICKIT schema..."

for file in $(ls $SQL_DIR/*.sql | sort); do
  SQL=$(<"$file")
  $SCRIPT_PATH/run-sql.sh $CLUSTER_ID $DATABASE $DB_USER $PROFILE "$SQL"
done

echo "Copying data to TICKIT tables..."
while IFS=',' read -r table s3_path delim timeformat; do
    SQL=$(sed \
        -e "s;{table};${table};g" \
        -e "s;{s3_path};${s3_path};g" \
        -e "s;{delim};${delim};g" \
        -e "s;{timeformat};${timeformat};g" \
        "$SQL_TEMPLATE_PATH/load-template.sql"
    )

    $SCRIPT_PATH/run-sql.sh $CLUSTER_ID $DATABASE $DB_USER $PROFILE "$SQL"
done < $SQL_TEMPLATE_PATH/tickit-paths.txt

echo "Done."