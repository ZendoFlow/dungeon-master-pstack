#!/usr/bin/env bash
# verify-plugin.sh - check Dungeon Master pstack files, JSON manifests, the
# marketplace logo, skill/agent frontmatter, and the zendoflow-dungeon-master install slug.
#
# Usage:
#   bash scripts/verify-plugin.sh

set -u

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fail=0

sha8() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | cut -c1-8
  else
    shasum -a 256 "$1" | cut -c1-8
  fi
}

readback() {
  local f="$1"
  printf '  %-44s %8s bytes  sha8 %s\n' "${f#"$ROOT"/}" "$(wc -c < "$f" | tr -d ' ')" "$(sha8 "$f")"
}

required=(
  LICENSE
  README.md
  plugin.json
  .cursor-plugin/plugin.json
  .cursor-plugin/marketplace.json
  .claude-plugin/plugin.json
  .claude-plugin/marketplace.json
  assets/logo.svg
  agents/dungeon-master.md
  skills/spellbook/SKILL.md
  skills/wish/SKILL.md
  skills/find-traps/SKILL.md
  skills/zone-of-truth/SKILL.md
  scripts/verify-plugin.sh
)

echo "Dungeon Master pstack plugin check"
echo "Repository root: $ROOT"
echo
echo "Required files:"
for rel in "${required[@]}"; do
  if [ -f "$ROOT/$rel" ]; then
    readback "$ROOT/$rel"
  else
    echo "  MISSING  $rel"
    fail=1
  fi
done

echo
echo "JSON manifests:"
if ! command -v python3 >/dev/null 2>&1; then
  echo "  ERROR  python3 not found; cannot validate JSON"
  fail=1
else
  while IFS= read -r -d '' j; do
    if python3 -m json.tool "$j" >/dev/null 2>&1; then
      printf '  valid    %s\n' "${j#"$ROOT"/}"
    else
      printf '  INVALID  %s\n' "${j#"$ROOT"/}"
      python3 -m json.tool "$j" 2>&1 | sed 's/^/           /'
      fail=1
    fi
  done < <(find "$ROOT" -path "$ROOT/.git" -prune -o -type f -name '*.json' -print0 | sort -z)
fi

echo
echo "Plugin logo:"
if [ -f "$ROOT/assets/logo.svg" ]; then
  if python3 - "$ROOT/assets/logo.svg" <<'PY'
import sys
import xml.etree.ElementTree as ET
path = sys.argv[1]
root = ET.parse(path).getroot()
tag = root.tag.split("}")[-1]
if tag != "svg":
    raise SystemExit("root element is not svg")
if root.get("viewBox") != "0 0 512 512":
    raise SystemExit("viewBox must be 0 0 512 512")
if root.get("width") != "512" or root.get("height") != "512":
    raise SystemExit("width and height must be 512")
rects = [el for el in root.iter() if el.tag.split("}")[-1] == "rect"]
if not rects:
    raise SystemExit("logo needs a full-bleed background plate")
plate = rects[0]
if plate.get("width") != "512" or plate.get("height") != "512":
    raise SystemExit("background plate must cover 512x512")
if not plate.get("fill"):
    raise SystemExit("background plate needs a solid fill")
PY
  then
    echo "  valid    assets/logo.svg"
  else
    echo "  INVALID  assets/logo.svg"
    fail=1
  fi
else
  echo "  MISSING  assets/logo.svg"
  fail=1
fi

echo
echo "Manifest references:"
if python3 - "$ROOT" <<'PY'
import json
import sys
from pathlib import Path

root = Path(sys.argv[1])
plugin = json.loads((root / ".cursor-plugin/plugin.json").read_text())
if plugin.get("logo") != "assets/logo.svg":
    raise SystemExit(".cursor-plugin/plugin.json logo must be assets/logo.svg")
if plugin.get("repository") != "https://github.com/ZendoFlow/dungeon-master-pstack":
    raise SystemExit(".cursor-plugin/plugin.json repository must use ZendoFlow")
if plugin.get("homepage") != "https://github.com/ZendoFlow/dungeon-master-pstack":
    raise SystemExit(".cursor-plugin/plugin.json homepage must use ZendoFlow")

for rel in (".cursor-plugin/marketplace.json", ".claude-plugin/marketplace.json"):
    market = json.loads((root / rel).read_text())
    if market.get("name") != "zendoflow-dungeon-master":
        raise SystemExit(f"{rel} marketplace slug must be zendoflow-dungeon-master")
    names = [p.get("name") for p in market.get("plugins", [])]
    if names != ["dungeon-master-pstack"]:
        raise SystemExit(f"{rel} plugin name must stay dungeon-master-pstack")

for rel in ("plugin.json", ".claude-plugin/plugin.json"):
    data = json.loads((root / rel).read_text())
    if data.get("repository") != "https://github.com/ZendoFlow/dungeon-master-pstack":
        raise SystemExit(f"{rel} repository must use ZendoFlow")
    if "logo" in data:
        raise SystemExit(f"{rel} cannot carry logo; Agent Plugins schema rejects extra fields")

stale = []
for path in root.rglob("*"):
    if ".git" in path.parts or not path.is_file():
        continue
    if path.name == "verify-plugin.sh":
        continue
    if path.suffix.lower() not in {".md", ".json", ".sh", ".svg"}:
        continue
    text = path.read_text(encoding="utf-8")
    if "github.com/ZendoHealth/" in text:
        stale.append(str(path.relative_to(root)))
if stale:
    raise SystemExit("stale ZendoHealth GitHub URLs: " + ", ".join(stale))
print("  valid    logo path, ZendoFlow URLs, zendoflow-dungeon-master install slug")
PY
then
  :
else
  fail=1
fi

echo
echo "Skill and agent frontmatter:"
if python3 - "$ROOT" <<'PY'
import sys
from pathlib import Path

root = Path(sys.argv[1])
errors = []

def parse_frontmatter(path: Path):
    text = path.read_text(encoding="utf-8")
    if not text.startswith("---\n"):
        errors.append(f"{path.relative_to(root)}: missing opening frontmatter")
        return None
    end = text.find("\n---\n", 4)
    if end < 0:
        errors.append(f"{path.relative_to(root)}: missing closing frontmatter")
        return None
    block = text[4:end]
    data = {}
    key = None
    folded = False
    chunks = []
    for raw in block.splitlines():
        if folded:
            if raw.startswith("  ") or raw.startswith("\t"):
                chunks.append(raw.strip())
                continue
            data[key] = " ".join(chunks).strip()
            folded = False
            key = None
            chunks = []
        if not raw.strip():
            continue
        if ":" not in raw:
            errors.append(f"{path.relative_to(root)}: invalid frontmatter line {raw!r}")
            continue
        k, v = raw.split(":", 1)
        k = k.strip()
        v = v.strip()
        if v in (">-", ">", "|", "|-"):
            key = k
            folded = True
            chunks = []
            continue
        data[k] = v.strip("\"'")
    if folded:
        data[key] = " ".join(chunks).strip()
    return data

skills = sorted((root / "skills").glob("*/SKILL.md"))
if len(skills) != 49:
    errors.append(f"expected 49 skills, found {len(skills)}")
for skill in skills:
    data = parse_frontmatter(skill)
    if not data:
        continue
    expected = skill.parent.name
    if data.get("name") != expected:
        errors.append(f"{skill.relative_to(root)}: name {data.get('name')!r} != {expected!r}")
    if not data.get("description"):
        errors.append(f"{skill.relative_to(root)}: missing description")

agent = root / "agents/dungeon-master.md"
data = parse_frontmatter(agent)
if data:
    if data.get("name") != "dungeon-master":
        errors.append("agents/dungeon-master.md: name must be dungeon-master")
    if not data.get("description"):
        errors.append("agents/dungeon-master.md: missing description")

if errors:
    raise SystemExit("\n".join(errors))
print(f"  valid    {len(skills)} skills and 1 agent")
PY
then
  :
else
  fail=1
fi

echo
if [ "$fail" -eq 0 ]; then
  echo "RESULT: PASS"
  exit 0
else
  echo "RESULT: FAIL"
  exit 1
fi
