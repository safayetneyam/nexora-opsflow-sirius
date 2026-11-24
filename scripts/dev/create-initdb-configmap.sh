#!/usr/bin/env bash
# Build the "mysql-initdb" ConfigMap from database/*.sql. The MySQL image runs these
# only when the data volume is empty (first start). Run from the repo root, in the VM.
set -euo pipefail
NS="${NS:-opsflow-dev}"
cd "$(dirname "$0")/../.."

kubectl -n "$NS" create configmap mysql-initdb \
  --from-file=01_schema.sql=database/01_schema.sql \
  --from-file=02_seed.sql=database/02_seed.sql \
  --dry-run=client -o yaml | kubectl -n "$NS" apply -f -
