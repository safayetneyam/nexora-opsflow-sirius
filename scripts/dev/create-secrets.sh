#!/usr/bin/env bash
# Create the MySQL credentials Secret in the DEV cluster with random values.
# Run inside the DEV VM. Nothing is written to disk or printed. Safe to re-run:
# an existing Secret is left untouched (rotating it would break an initialised volume).
set -euo pipefail
NS="${NS:-opsflow-dev}"

kubectl get ns "$NS" >/dev/null 2>&1 || kubectl create ns "$NS"

if kubectl -n "$NS" get secret mysql-credentials >/dev/null 2>&1; then
  echo "secret mysql-credentials already exists, leaving it as is"
  exit 0
fi

rand() { head -c 24 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 24; }

kubectl -n "$NS" create secret generic mysql-credentials \
  --from-literal=MYSQL_ROOT_PASSWORD="$(rand)" \
  --from-literal=MYSQL_USER=opsflow_app \
  --from-literal=MYSQL_PASSWORD="$(rand)"
echo "secret mysql-credentials created in $NS"
