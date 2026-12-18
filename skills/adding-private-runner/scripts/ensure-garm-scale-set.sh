#!/usr/bin/env bash
# Register a private personal repository with GARM and ensure one CI scale set.
# Usage: ensure-garm-scale-set.sh <owner> <repo> <scale-set-name> <flavor> <max-runners> [labels]
# Flavors: runner-ci (normal 4 vCPU/16 GiB), runner-small (2 vCPU/4 GiB).
set -euo pipefail

if [[ $# -lt 5 || $# -gt 6 ]]; then
  echo "Usage: $0 <owner> <repo> <scale-set-name> <flavor> <max-runners> [labels]" >&2
  exit 2
fi

OWNER="$1"
REPO="$2"
SCALE_SET_NAME="$3"
FLAVOR="$4"
MAX_RUNNERS="$5"
LABELS="${6:-self-hosted,linux,x64,docker-tests}"
CREDENTIAL="${GARM_CREDENTIAL:-github-tedivm}"
REMOTE="${BRAIN_SSH_HOST:-tedivm@brain.tdvm.net}"

if [[ ! "${SCALE_SET_NAME}" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
  echo "ERROR: scale-set-name must be lowercase letters, digits, and hyphens only" >&2
  exit 1
fi
if [[ ! "${FLAVOR}" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
  echo "ERROR: flavor must be lowercase letters, digits, and hyphens only" >&2
  exit 1
fi
if [[ ! "${MAX_RUNNERS}" =~ ^[1-9][0-9]*$ ]]; then
  echo "ERROR: max-runners must be a positive integer" >&2
  exit 1
fi
if [[ -z "${MIN_IDLE_RUNNERS:-}" ]]; then
  case "${FLAVOR}" in
    runner-ci) MIN_IDLE_RUNNERS=1 ;;
    runner-small) MIN_IDLE_RUNNERS=2 ;;
    *) MIN_IDLE_RUNNERS=0 ;;
  esac
fi
if [[ ! "${MIN_IDLE_RUNNERS}" =~ ^[0-9]+$ ]]; then
  echo "ERROR: min-idle-runners must be a non-negative integer" >&2
  exit 1
fi

ssh "${REMOTE}" bash -s -- "${OWNER}" "${REPO}" "${SCALE_SET_NAME}" "${FLAVOR}" "${MAX_RUNNERS}" "${MIN_IDLE_RUNNERS}" "${LABELS}" "${CREDENTIAL}" <<'REMOTE_SCRIPT'
set -euo pipefail

OWNER="$1"
REPO="$2"
SCALE_SET_NAME="$3"
FLAVOR="$4"
MAX_RUNNERS="$5"
MIN_IDLE_RUNNERS="$6"
LABELS="$7"
CREDENTIAL="$8"

if ! garm-cli github credentials list --format json | \
  jq -e --arg c "${CREDENTIAL}" 'any(.[]; .name == $c)' >/dev/null; then
  echo "ERROR: GARM credential '${CREDENTIAL}' not found on host." >&2
  exit 1
fi

if ! incus profile show "${FLAVOR}" --project ci-runners >/dev/null 2>&1; then
  echo "ERROR: Incus profile '${FLAVOR}' not found in project ci-runners." >&2
  echo "Expected profiles: runner-ci (normal), runner-small (lint)." >&2
  exit 1
fi

if ! garm-cli repo list --format json | \
  jq -e --arg o "${OWNER}" --arg n "${REPO}" \
    'any(.[]; .owner == $o and .name == $n)' >/dev/null; then
  echo "Adding repository ${OWNER}/${REPO} to GARM..."
  garm-cli repo add \
    --owner "${OWNER}" \
    --name "${REPO}" \
    --credentials "${CREDENTIAL}" \
    --forge-type github \
    --random-webhook-secret=true
else
  echo "Repository ${OWNER}/${REPO} already registered with GARM."
fi

if garm-cli scaleset list --repo "${OWNER}/${REPO}" --format json | \
  jq -e --arg n "${SCALE_SET_NAME}" 'any(.[]; .name == $n)' >/dev/null; then
  echo "Scale set ${SCALE_SET_NAME} already exists for ${OWNER}/${REPO}."
else
  echo "Creating GARM scale set ${SCALE_SET_NAME} (${FLAVOR}, min idle ${MIN_IDLE_RUNNERS}, max ${MAX_RUNNERS})..."
  garm-cli scaleset add \
    --repo "${OWNER}/${REPO}" \
    --provider-name incus_local \
    --image ubuntu24.04-compat-v1 \
    --name "${SCALE_SET_NAME}" \
    --flavor "${FLAVOR}" \
    --enabled \
    --min-idle-runners="${MIN_IDLE_RUNNERS}" \
    --max-runners="${MAX_RUNNERS}" \
    --extra-specs='{"disable_updates": true}' \
    --os-arch amd64 \
    --os-type linux \
    --labels="${LABELS}"
fi

echo "Scale set ready: ${SCALE_SET_NAME}"
REMOTE_SCRIPT
