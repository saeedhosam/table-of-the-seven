#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "==> Validating table-of-the-seven repository..."

# 1. Syntax check shell scripts
bash -n scripts/validate-repo.sh

# 2. Ensure banned bloat from Decree stays absent
if [ -e "GEMINI.md" ] || [ -e "scripts/install.sh" ] || [ -d "skills/table-of-the-seven/scripts" ]; then
  echo "ERROR: Prohibited artifact found (GEMINI.md, scripts/install.sh, or runtime skill scripts/)" >&2
  exit 1
fi

# 3. Validate SKILL.md, manifests, links, and seat parity using Python stdlib
python3 - <<'PY'
import json
import pathlib
import re
import sys

root = pathlib.Path(".")
skill_dir = root / "skills" / "table-of-the-seven"
skill_md = skill_dir / "SKILL.md"

assert skill_md.is_file(), f"Missing {skill_md}"
text = skill_md.read_text(encoding="utf-8")
lines = text.splitlines()
assert len(lines) <= 260, f"SKILL.md too long: {len(lines)} lines (max 260)"

# Parse YAML frontmatter boundaries
assert lines[0].strip() == "---", "SKILL.md must start with YAML frontmatter '---'"
end_idx = None
for i in range(1, len(lines)):
    if lines[i].strip() == "---":
        end_idx = i
        break
assert end_idx is not None, "SKILL.md missing closing frontmatter '---'"
fm_text = "\n".join(lines[1:end_idx])

name_m = re.search(r"^name:\s*(.+)$", fm_text, re.M)
assert name_m, "Frontmatter missing 'name'"
skill_name = name_m.group(1).strip().strip("'\"")
assert skill_name == "table-of-the-seven", f"Unexpected skill name: {skill_name}"
assert len(skill_name) <= 64 and re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", skill_name)

assert re.search(r"^description:", fm_text, re.M), "Frontmatter missing 'description'"
# Extract folded/multiline description text cleanly
desc_m = re.search(r"^description:\s*>-\n((?:[ \t]+.*\n?)+)", fm_text, re.M)
if desc_m:
    desc = " ".join(line.strip() for line in desc_m.group(1).splitlines())
else:
    single_m = re.search(r"^description:\s*(.+)$", fm_text, re.M)
    desc = single_m.group(1).strip().strip("'\"") if single_m else ""
assert 1 <= len(desc) <= 1024, f"Description length {len(desc)} out of 1..1024 range"

compat_m = re.search(r"^compatibility:\s*>-\n((?:[ \t]+.*\n?)+)", fm_text, re.M)
if compat_m:
    compat = " ".join(line.strip() for line in compat_m.group(1).splitlines())
    assert len(compat) <= 500, f"Compatibility length {len(compat)} > 500"

assert re.search(r"^license:\s*MIT\s*$", fm_text, re.M), "Frontmatter missing 'license: MIT'"
ver_m = re.search(r'^\s+version:\s*"(\d+\.\d+\.\d+)"\s*$', fm_text, re.M)
assert ver_m, "Frontmatter missing valid metadata.version (semver X.Y.Z)"
version = ver_m.group(1)

# Relative Markdown links inside SKILL.md
for link in re.findall(r"\]\((\./[^)]+)\)", text):
    target = (skill_dir / link).resolve()
    assert target.exists(), f"Broken relative link in SKILL.md: {link} -> {target}"

# Validate all JSON manifests
manifests = [
    root / "plugin.json",
    root / ".claude-plugin" / "plugin.json",
    root / ".claude-plugin" / "marketplace.json",
    root / ".codex-plugin" / "plugin.json",
    root / ".cursor-plugin" / "plugin.json",
    root / "gemini-extension.json",
]
for mpath in manifests:
    assert mpath.is_file(), f"Missing manifest: {mpath}"
    data = json.loads(mpath.read_text(encoding="utf-8"))
    assert data.get("name") == "table-of-the-seven", f"{mpath}: name != table-of-the-seven"
    if "version" in data:
        assert data["version"] == version, f"{mpath}: version {data['version']} != {version}"
    if mpath.name == "marketplace.json":
        plugins = data.get("plugins", [])
        assert len(plugins) == 1 and plugins[0].get("source") == "./"
        assert plugins[0].get("version") == version, f"{mpath}: plugins[0].version != {version}"
    if mpath.name == "gemini-extension.json":
        skills = data.get("skills", [])
        assert "skills/table-of-the-seven" in skills
        for s in skills:
            assert (root / s / "SKILL.md").is_file(), f"gemini-extension.json missing skill path: {s}"

# Seat parity across SKILL.md, personas.md, harness-adapters.md, README.md
seats = [
    "razor",
    "invariant-guard",
    "sentinel",
    "advocate",
    "scope-guard",
    "pragmatist",
    "operator",
]
parity_files = [
    skill_md,
    skill_dir / "references" / "personas.md",
    skill_dir / "references" / "harness-adapters.md",
    root / "README.md",
]
for pf in parity_files:
    assert pf.is_file(), f"Missing file for parity check: {pf}"
    content = pf.read_text(encoding="utf-8")
    for seat in seats:
        assert f"`{seat}`" in content, f"Seat `{seat}` missing in {pf}"

print(f"OK: SKILL.md ({len(lines)} lines), {len(manifests)} JSON manifests, relative links, and 7-seat parity verified.")
PY
