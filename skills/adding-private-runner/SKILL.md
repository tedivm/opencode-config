---
name: adding-private-runner
description: Use when adding the private self-hosted GitHub Actions runners on brain.tdvm.net to the current repository, including normal/small GARM scale-set registration, workflow runs-on migration, and repo secrets/settings. Don't use for installing or modifying the runner host itself.
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/house_brain
---

# Adding the Private Runner to a Repository

Configure the current repository to use the private ephemeral GitHub Actions
runner stack on `brain.tdvm.net` (GARM + Incus QEMU VMs). The stack has two
default runner sets per repository:

1. **Normal (`runner-ci` profile):** 4 vCPU, 16 GiB RAM, 40 GiB disk, min idle `1`, max concurrency `1`.
   Use for tests, Docker/Compose builds, Playwright, Go/Python builds, and
   anything needing Docker or significant resources. Memory is allocated on
   demand, so an idle warm VM uses only a few hundred MiB.
2. **Small (`runner-small` profile):** 2 vCPU, 4 GiB RAM, 20 GiB disk, min idle `2`, max concurrency `4`.
   Use for linters, formatters, static analysis, and lightweight checks.
   4 GiB is chosen instead of 2 GiB to leave headroom for the runner, Node/Go
   /Python tooling, and transient package/linter memory; raise max runners only
   after checking host memory headroom.

The runner is for private personal repositories under `tedivm`, with one
disposable VM per job.

## Preconditions

Run from the root of the target repository. Require:

- `gh` authenticated for GitHub (`gh auth status`).
- SSH access to `tedivm@brain.tdvm.net`.
- A private repository owned by `tedivm`.
- Healthy runner host: GARM active, `incus_local` provider present, Incus image
  `ubuntu24.04-compat-v1` in project `ci-runners`, and both `runner-ci` and
  `runner-small` profiles present.

Verify repository and host:

```bash
gh repo view --json nameWithOwner,owner,name,visibility,defaultBranchRef,url
ssh tedivm@brain.tdvm.net \
  'systemctl is-active --quiet garm && garm-cli provider list | grep -q incus_local && incus image alias list --project ci-runners --format csv | grep -q "^ubuntu24.04-compat-v1," && incus profile show runner-ci --project ci-runners >/dev/null && incus profile show runner-small --project ci-runners >/dev/null'
```

Abort if the repo is public or not owned by `tedivm`; self-hosted runners must
not be attached to public repositories. If the host check fails, tell the user
to run `~/services/github-runners/preflight/preflight.sh` on the host and stop.

## Workflow

Copy this checklist and mark items as completed:

- [ ] Step 1: Inspect repository and existing GARM scale sets
- [ ] Step 2: Register repository with GARM and ensure normal + small scale sets
- [ ] Step 3: Ask whether the repo needs LiteLLM access and configure secret
- [ ] Step 4: Apply repository security settings
- [ ] Step 5: Migrate workflow `runs-on` targets (lint -> small, rest -> normal)
- [ ] Step 6: Review diff and report/set up verification

### Step 1: Inspect repository and existing scale sets

Get the repository owner/name from `gh repo view`. Use `tedivm` as owner for
this deployment.

Inspect existing GARM scale sets for this repo:

```bash
ssh tedivm@brain.tdvm.net \
  'garm-cli scaleset list --repo <owner>/<repo> --format json'
```

Reuse any existing scale set by its `flavor`:

- `flavor == "runner-ci"` -> existing normal scale set name
- `flavor == "runner-small"` -> existing small scale set name

If none exist, derive names from the repo name:

```bash
BASE="ci-$(printf '%s' "$REPO_NAME" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//')"
NORMAL_SCALE_SET="$BASE"
SMALL_SCALE_SET="${BASE}-small"
```

If one exists already (for example an existing normal runner set named
`ci-runners-test`), reuse it and name the missing set `${NORMAL_SCALE_SET}-small`.
Keep names lowercase with hyphens; default max runners are `1` normal and `4`
small.

### Step 2: Register repository with GARM and ensure both scale sets

Run the bundled script from this skill directory twice:

```bash
~/.config/opencode/skills/adding-private-runner/scripts/ensure-garm-scale-set.sh \
  <owner> <repo> "$NORMAL_SCALE_SET" runner-ci 1 self-hosted,linux,x64,docker-tests

~/.config/opencode/skills/adding-private-runner/scripts/ensure-garm-scale-set.sh \
  <owner> <repo> "$SMALL_SCALE_SET" runner-small 4 self-hosted,linux,x64,docker-tests,small
```

The script checks the existing `github-tedivm` GARM credential, adds the
repository entity if missing, and creates each scale set if missing with:

- provider `incus_local`
- image `ubuntu24.04-compat-v1`
- normal flavor `runner-ci`, min idle `1`, max `1`
- small flavor `runner-small`, min idle `2`, max `4`
- `extra_specs={"disable_updates": true}` to skip cloud-init package upgrades on every boot (warm startup speedup)

For higher concurrency on the normal set, raise max runners only after checking
host memory headroom (each normal VM is 16 GiB; each small VM is 4 GiB).

### Step 3: Ask about LiteLLM access and configure secrets

Ask the user with the question tool:

> Does this repository need CI access to the LiteLLM model endpoint
> (`http://192.168.129.1:14113`)?

- **No:** Do not add `LITELLM_CI_API_KEY`; leave any existing secret untouched
  unless the user explicitly asks to remove it. Mention that workflows can
  still use the runner for Docker/build/test jobs.
- **Yes:** Store the existing database-free LiteLLM master key as the GitHub
  repository secret `LITELLM_CI_API_KEY` without printing it:

```bash
set -o pipefail
ssh tedivm@brain.tdvm.net \
  'set -euo pipefail; set -a; . ~/services/litellm/.env; set +a; printf "%s" "$LITELLM_MASTER_KEY"' \
  | gh secret set LITELLM_CI_API_KEY --repo "<owner>/<repo>"
gh secret list --repo "<owner>/<repo>"
```

Do not echo the key. LiteLLM runs database-free, so this is the existing master
key (no virtual keys/budgets). Workflows that need model access should use:

```yaml
env:
  LITELLM_BASE_URL: http://192.168.129.1:14113
  LITELLM_CI_API_KEY: ${{ secrets.LITELLM_CI_API_KEY }}
```

### Step 4: Apply repository security settings

Confirm private visibility and set read-only default workflow permissions:

```bash
gh api --method PUT "repos/<owner>/<repo>/actions/permissions/workflow" \
  -f default_workflow_permissions=read \
  -F can_approve_pull_request_reviews=false >/dev/null
```

Review collaborators:

```bash
gh api "repos/<owner>/<repo>/collaborators" --jq '.[].login'
```

Warn if anyone other than the single intended user is a collaborator.

Instruct the user to open `https://github.com/<owner>/<repo>/settings/actions`
and, under **Approval for running fork pull request workflows from
contributors**, choose **Require approval for all external contributors** (or
the strictest available option on that repo). This setting has no reliable CLI
endpoint; do not claim it was changed if it was only described.

### Step 5: Migrate workflow `runs-on` targets

Preview changes first:

```bash
~/.config/opencode/skills/adding-private-runner/scripts/migrate-workflows.sh \
  "$NORMAL_SCALE_SET" "$SMALL_SCALE_SET" --dry-run
```

The script updates only `runs-on` entries targeting `ubuntu-latest` (scalar or
single-item array). It routes lint/format/static workflows by filename to the
small scale set and other workflows to the normal scale set. It leaves
`macos-*`, `windows-*`, and existing custom labels untouched.

Review the dry-run output:

- Linters/formatters/static checks (black, ruff, mypy, isort, tomlsort,
  prettier, dapperdata, paracelsus, lockfiles, etc.) belong on the small set.
- Tests, Docker/Compose builds, Playwright, frontend builds, and anything
  needing Docker or heavy resources belong on the normal set.
- Workflows requiring huge hosted-only tooling (for example Android Studio)
  should stay on GitHub-hosted runners.
- If a mixed workflow has both lint and heavy jobs, edit its `runs-on` lines
  manually per job after running the script.

Apply changes:

```bash
~/.config/opencode/skills/adding-private-runner/scripts/migrate-workflows.sh \
  "$NORMAL_SCALE_SET" "$SMALL_SCALE_SET"
git diff -- .github/workflows
```

Review the diff for only intended `runs-on` replacements. Do not commit or
push without explicit user approval. If the repo has no `.github/workflows`
files, still complete steps 1-4 and report that no workflows needed changing.

### Step 6: Verify and report

After the user approves/pushes the workflow changes:

1. Dispatch or trigger a workflow and watch it:
   ```bash
   gh run list --repo "<owner>/<repo>" --limit 5
   ```
2. Confirm GARM sees both scale sets and no stray instances remain:
   ```bash
   ssh tedivm@brain.tdvm.net \
     'garm-cli scaleset list --repo <owner>/<repo>; incus list --project ci-runners'
   ```
3. Confirm workflow YAML is valid via repo tests or a workflow run.

Report:

- Normal and small scale-set names, flavors, min idle, max runners, and `disable_updates` setting
- Whether `LITELLM_CI_API_KEY` was configured (name only, never value)
- Workflow files routed to small vs normal, and any left on GitHub-hosted runners
- Security settings changed and the fork-approval UI reminder
- Whether changes are committed/pushed and any remaining verification

## Edge cases

- **Public repo or non-`tedivm` owner:** stop and explain the runner is scoped
  to private personal repositories.
- **GARM credential missing:** tell the user `github-tedivm` must exist on the
  host; do not create GitHub credentials from this skill.
- **Existing normal scale set with a custom name:** reuse it and create the
  small set as `${NORMAL_SCALE_SET}-small` unless a `runner-small` set exists.
- **Existing scale set missing one flavor:** create only the missing set via
  the script; do not duplicate the existing one.
- **Workflow uses `runs-on` arrays or matrix expressions:** the script only
  replaces exact `ubuntu-latest` entries; list any remaining occurrences with
  `git grep 'ubuntu-latest' -- .github/workflows` and handle manually.
- **LiteLLM virtual keys:** do not run `/key/generate`; the host LiteLLM is
  database-free and only supports the existing master key.
