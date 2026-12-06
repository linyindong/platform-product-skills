#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="$ROOT_DIR/skills"
README_FILE="$ROOT_DIR/README.md"
MAX_SKILL_LINES=260

errors=0

fail() {
  echo "FAIL: $1" >&2
  errors=$((errors + 1))
}

pass() {
  echo "OK:   $1"
}

if [[ ! -d "$SKILLS_DIR" ]]; then
  fail "skills/ directory not found"
  exit 1
fi

skill_count=0
for skill_path in "$SKILLS_DIR"/platform-*; do
  [[ -d "$skill_path" ]] || continue
  skill_name="$(basename "$skill_path")"
  skill_count=$((skill_count + 1))
  skill_md="$skill_path/SKILL.md"
  openai_yaml="$skill_path/agents/openai.yaml"

  # 1. SKILL.md exists
  if [[ ! -f "$skill_md" ]]; then
    fail "$skill_name: missing SKILL.md"
    continue
  fi

  # 2. Valid YAML frontmatter with matching name and non-empty description
  fm_name="$(awk '/^---$/{c++; next} c==1 && /^name:/{sub(/^name:[[:space:]]*/, ""); print; exit}' "$skill_md")"
  fm_desc="$(awk '/^---$/{c++; next} c==1 && /^description:/{sub(/^description:[[:space:]]*/, ""); print; exit}' "$skill_md")"

  if [[ "$fm_name" != "$skill_name" ]]; then
    fail "$skill_name: frontmatter name '$fm_name' does not match folder '$skill_name'"
  fi
  if [[ -z "$fm_desc" ]]; then
    fail "$skill_name: missing frontmatter description"
  fi

  # 3. Line-count budget to prevent attention dilution
  line_count="$(wc -l < "$skill_md")"
  if (( line_count > MAX_SKILL_LINES )); then
    fail "$skill_name: SKILL.md has $line_count lines (budget: <= $MAX_SKILL_LINES)"
  else
    pass "$skill_name: SKILL.md ($line_count lines)"
  fi

  # 4. Codex metadata exists and has required keys
  if [[ ! -f "$openai_yaml" ]]; then
    fail "$skill_name: missing agents/openai.yaml"
  else
    for key in "display_name:" "short_description:" "default_prompt:"; do
      if ! grep -q "$key" "$openai_yaml"; then
        fail "$skill_name: agents/openai.yaml missing '$key'"
      fi
    done
  fi

  # 5. All referenced references/*.md files exist
  while IFS= read -r ref_path; do
    [[ -z "$ref_path" ]] && continue
    if [[ ! -f "$skill_path/$ref_path" ]]; then
      fail "$skill_name: referenced file '$ref_path' does not exist"
    fi
  done < <(grep -oE 'references/[A-Za-z0-9_./-]+\.md' "$skill_md" | sort -u || true)

  # 6. Specialist skills must not claim to be the default entry/operating layer
  if [[ "$skill_name" != "platform-product-orchestrator" ]]; then
    if grep -qi "default operating layer" "$skill_md"; then
      fail "$skill_name: specialist skill must not claim 'default operating layer'"
    fi
    if ! grep -q "platform-product-orchestrator is the entry point" "$skill_md"; then
      fail "$skill_name: description should declare platform-product-orchestrator as entry point"
    fi
  fi

  # 7. Listed in README.md
  if ! grep -q "$skill_name" "$README_FILE"; then
    fail "$skill_name: not mentioned in README.md"
  fi
done

# 8. Every specialist skill must be wired into orchestrator
orch_md="$SKILLS_DIR/platform-product-orchestrator/SKILL.md"
for skill_path in "$SKILLS_DIR"/platform-*; do
  [[ -d "$skill_path" ]] || continue
  skill_name="$(basename "$skill_path")"
  [[ "$skill_name" == "platform-product-orchestrator" ]] && continue
  if ! grep -q "$skill_name" "$orch_md"; then
    fail "orchestrator: does not reference specialist '$skill_name'"
  fi
done

echo "---"
echo "Checked $skill_count skills."
if (( errors > 0 )); then
  echo "Validation FAILED with $errors error(s)." >&2
  exit 1
fi
echo "All checks PASSED."
