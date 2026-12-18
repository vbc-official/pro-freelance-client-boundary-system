#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="490"
SKILL_SLUG="pro-freelance-client-boundary-system"
REPO_URL="https://github.com/vbc-official/pro-freelance-client-boundary-system.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Service Type & Pricing Model" "Fixed-fee project, monthly retainer, or hourly/day-rate consulting."
  printf '  - %s: %s\n' "Core Deliverables & Timeline" "What is included, target milestones, and expected client feedback turnaround."
  printf '  - %s: %s\n' "Common Friction Points" "Issues experienced previously (endless revisions, weekend pings, late payments, missing client assets)."
  printf '  - %s: %s\n' "Payment Schedule Preference" "Preferred split (e.g., 50/50, 40/30/30, or 100% upfront monthly retainer)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Scope of Work & Exclusions clause template."
  printf '%s\n' "2. [ ] Client Welcome & Communication Boundaries 1-pager."
  printf '%s\n' "3. [ ] 3 Change-Order / Scope-Creep response scripts."
  printf '%s\n' "4. [ ] 3-stage overdue invoice follow-up email sequence."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
