#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="307"
SKILL_SLUG="seo-schema-markup-structured-data"
REPO_URL="https://github.com/vbc-official/seo-schema-markup-structured-data.git"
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
  printf '  - %s: %s\n' "Page Type & Template" "Target template (Article, Product, SoftwareApplication, FAQPage, HowTo, LocalBusiness, Event, BreadcrumbList)."
  printf '  - %s: %s\n' "Visible Page Data Fields" "Exact values rendered on the page (title, author, publish/modified date, price, currency, availability, SKU, rating)."
  printf '  - %s: %s\n' "Canonical Entity URLs" "Site base URL, organization logo URL, social `sameAs` links, and author profile URLs."
  printf '  - %s: %s\n' "Existing Schema Output" "Current JSON-LD blocks emitted by CMS plugins or custom code to detect conflicts."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Production-ready JSON-LD `@graph` template with dynamic field bindings documented."
  printf '%s\n' "2. [ ] Visible-content parity verification table mapping each JSON-LD property to its DOM element."
  printf '%s\n' "3. [ ] Zero-error validation confirmation from Schema.org Validator and Google Rich Results Test."
  printf '%s\n' "4. [ ] Cleanup plan for any redundant or conflicting CMS schema plugins."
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
