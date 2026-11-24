#!/usr/bin/env bash
# D2-02.3 Load locally built images into the DEV VM's K3s (containerd).
# Run on the host, from the repo root, after building the images. The VM has no Docker,
# so the images are streamed through "docker save" into "k3s ctr images import".
# Usage: scripts/dev/load-images.sh [version]     (default 1.0.0)
set -euo pipefail
V="${1:-1.0.0}"

for img in opsflow-backend opsflow-frontend; do
  echo "loading $img:$V ..."
  docker save "$img:$V" | vagrant ssh -c "sudo k3s ctr images import -"
done
vagrant ssh -c "sudo k3s ctr images ls | grep opsflow"
