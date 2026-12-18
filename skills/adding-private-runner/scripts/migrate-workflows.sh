#!/usr/bin/env bash
# Update GitHub Actions workflow runs-on targets from ubuntu-latest to the
# private runner scale sets: lint/static workflows -> small, everything else -> normal.
# Usage: migrate-workflows.sh <normal-scale-set> <small-scale-set> [--dry-run]
set -euo pipefail

if [[ $# -lt 2 || $# -gt 3 ]]; then
  echo "Usage: $0 <normal-scale-set> <small-scale-set> [--dry-run]" >&2
  exit 2
fi

NORMAL_SCALE_SET="$1"
SMALL_SCALE_SET="$2"
DRY_RUN="${3:-}"
LINT_REGEX="${LINT_REGEX:-lint|black|ruff|mypy|isort|tomlsort|prettier|dapperdata|paracelsus|format|static|lock|label|stale|release-drafter|merge_master|update-algolia|readme_update}"

for name in "${NORMAL_SCALE_SET}" "${SMALL_SCALE_SET}"; do
  if [[ ! "${name}" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
    echo "ERROR: scale-set names must be lowercase letters, digits, and hyphens only" >&2
    exit 1
  fi
done
if [[ "${DRY_RUN}" != "" && "${DRY_RUN}" != "--dry-run" ]]; then
  echo "Usage: $0 <normal-scale-set> <small-scale-set> [--dry-run]" >&2
  exit 2
fi
if [[ ! -d .github/workflows ]]; then
  echo "No .github/workflows directory in $(pwd)." >&2
  exit 0
fi

shopt -s nullglob
files=(.github/workflows/*.yml .github/workflows/*.yaml)
if [[ ${#files[@]} -eq 0 ]]; then
  echo "No workflow YAML files in .github/workflows." >&2
  exit 0
fi

changed=0
for f in "${files[@]}"; do
  if ! grep -Eq '^[[:space:]]*runs-on:[[:space:]]*(\[[[:space:]]*)?["'"'"']?ubuntu-latest(["'"'"']?[[:space:]]*\]?)[[:space:]]*(#.*)?$' "$f"; then
    continue
  fi

  base="$(basename "$f")"
  if printf '%s' "${base}" | grep -Eqi "${LINT_REGEX}"; then
    target="${SMALL_SCALE_SET}"
    bucket="small"
  else
    target="${NORMAL_SCALE_SET}"
    bucket="normal"
  fi

  if [[ "${DRY_RUN}" == "--dry-run" ]]; then
    echo "[${bucket}] would update: $f -> ${target}"
    changed=$((changed + 1))
    continue
  fi

  TARGET="${target}" perl -0pi -e '
    s/^([ \t]*runs-on:[ \t]*)["\x27]?ubuntu-latest["\x27]?([ \t]*(?:#[^\n]*)?)$/$1$ENV{TARGET}$2/mg;
    s/^([ \t]*runs-on:[ \t]*\[)([ \t]*)["\x27]?ubuntu-latest["\x27]?([ \t]*\])([ \t]*(?:#[^\n]*)?)$/$1$2$ENV{TARGET}$3$4/mg;
  ' "$f"
  echo "[${bucket}] updated: $f -> ${target}"
  changed=$((changed + 1))
done

if [[ "${changed}" -eq 0 ]]; then
  echo "No runs-on: ubuntu-latest entries found."
else
  echo "Updated ${changed} workflow file(s)."
  if [[ "${DRY_RUN}" == "--dry-run" ]]; then
    echo "Dry run only; rerun without --dry-run to apply."
  fi
fi
