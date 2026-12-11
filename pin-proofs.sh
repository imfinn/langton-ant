#!/usr/bin/env bash
# Pin links and the submodule together. Never push or commit automatically.
set -euo pipefail
cd "$(dirname "$0")"
if [[ $# != 1 || ! $1 =~ ^[0-9a-f]{7,40}$ ]]; then
  echo "Usage: ./pin-proofs.sh <commit>" >&2
  exit 2
fi
before=$(git rev-parse HEAD:proofs)
git submodule update --init proofs
git -C proofs fetch origin main
after=$(git -C proofs rev-parse --verify "$1^{commit}")
git -C proofs merge-base --is-ancestor "$after" FETCH_HEAD
git -C proofs checkout --detach "$after"
python3 - "$before" "$after" <<'PY'
from pathlib import Path
import sys
p=Path('README.md')
p.write_text(p.read_text().replace(sys.argv[1],sys.argv[2]))
PY
git diff --stat -- README.md proofs
