#!/usr/bin/env bash
set -euo pipefail

ev=$1
candidate=$2
reports=$3
mkdir -p "$reports"

cp pyproject.toml "$reports/original-pyproject.toml"
trap 'cp "$reports/original-pyproject.toml" pyproject.toml' EXIT
python - "$candidate" <<'PY'
import hashlib
import json
import sys
from pathlib import Path

wheel = Path(sys.argv[1]).resolve(strict=True)
digest = hashlib.sha256(wheel.read_bytes()).hexdigest()
with Path("pyproject.toml").open("a", encoding="utf-8") as manifest:
    manifest.write('\n[dependency-groups]\nnative = ["peaches==0.6.0"]\n')
    manifest.write('\n[tool.evok.sources]\n')
    manifest.write(f'peaches = {{ path = {json.dumps(str(wheel))}, sha256 = "{digest}" }}\n')
    manifest.write('requ = { index = true }\n')
PY
"$ev" install --group native
cp evok.lock "$reports/evok.lock"
"$ev" sync
cmp evok.lock "$reports/evok.lock"
"$ev" env verify
"$ev" exec peaches check src tests --json > "$reports/syntax.json"
"$ev" exec peaches lint --profile wispsy-core-v1 src tests --json > "$reports/core.json"
"$ev" exec peaches test tests --backend unittest --coverage-source src/apiconn \
  --coverage-kind line --coverage-process-scope worker-only --json > "$reports/tests.json"
python - "$reports/tests.json" <<'PY'
import json
import sys
from pathlib import Path

report = json.loads(Path(sys.argv[1]).read_bytes())
assert report["passed"] and len(report["test_ids"]) == report["counts"]["passed"] > 0
assert not report["blocked_test_ids"] and not report["incomplete_test_ids"]
assert report["coverage_status"]["state"] == "complete"
assert report["coverage"]["statements"] >= report["coverage"]["covered"] > 0
print(report["counts"], report["coverage"]["percent"])
PY

"$ev" exec python - "$reports/evok.lock" <<'PY'
import importlib.metadata
import json
import sys
from pathlib import Path

lock = json.loads(Path(sys.argv[1]).read_bytes())
requ = next(item for item in lock["wheels"] if item["filename"].startswith("requ-"))
distribution = importlib.metadata.distribution("requ")
assert requ["url"].startswith("https://files.pythonhosted.org/")
assert requ["filename"].startswith(f"requ-{distribution.version}-")
assert not requ.get("direct", False)
distribution.locate_file("requ/__init__.py").unlink()
PY
if "$ev" env verify; then
  echo "Evok accepted a damaged installed requ distribution" >&2
  exit 1
fi
"$ev" sync
"$ev" env verify
"$ev" exec python -c 'import apiconn, requ'
cmp evok.lock "$reports/evok.lock"

cp "$reports/original-pyproject.toml" pyproject.toml
trap - EXIT
"$ev" build --cache --dist "$reports/dist" --receipt "$reports/build.json"
for format in whl tar.gz; do
  uv venv --python 3.14 "$reports/installed-$format"
  uv pip install --python "$reports/installed-$format/bin/python" "$reports/dist/"*."$format"
  "$reports/installed-$format/bin/python" -I -c 'import apiconn'
  uv pip check --python "$reports/installed-$format/bin/python"
done
