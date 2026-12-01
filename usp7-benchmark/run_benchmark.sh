#!/usr/bin/env bash
set -euo pipefail

echo "=== System & GPU check ==="
df -h /content
nvidia-smi --query-gpu=name,memory.total,driver_version,compute_cap --format=csv,noheader

echo "=== Installing uv (if needed) ==="
if ! command -v uv >/dev/null 2>&1; then
  pip install -q uv
fi
uv --version

echo "=== Creating Python 3.12 venv and installing boltz[cuda] ==="
if [ ! -d /content/boltz-venv ]; then
  uv venv --python 3.12 /content/boltz-venv
fi
uv pip install --python /content/boltz-venv/bin/python 'boltz[cuda]'

mkdir -p /content/usp7-work/out

for name in 01_usp7_ubiquitin 02_usp7_ft671 03_usp7_aspirin; do
  done_flag="/content/usp7-work/out/${name}.done"
  if [ -f "$done_flag" ]; then
    echo "=== Skipping $name (already done) ==="
    continue
  fi
  echo "=== Running $name ==="
  t0=$(date +%s)
  /content/boltz-venv/bin/boltz predict "/content/usp7-work/${name}.yaml" \
    --model boltz2 \
    --use_msa_server \
    --no_kernels \
    --out_dir "/content/usp7-work/out/${name}"
  t1=$(date +%s)
  echo "DONE $name in $((t1 - t0))s"
  tar czf "/content/usp7-work/out/${name}_pred.tgz" -C "/content/usp7-work/out" "${name}"
  echo "PACKED ${name}_pred.tgz"
  touch "$done_flag"
done

echo "=== Outputs ==="
find /content/usp7-work/out -maxdepth 5 -type f | sort
echo "JOB_COMPLETE"
