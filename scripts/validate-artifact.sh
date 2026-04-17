#!/usr/bin/env bash
# validate-artifact.sh — Validates a knowledge artifact against its schema
# Usage: scripts/validate-artifact.sh <path-to-artifact.md>
# Exit code: 0 = PASS, 1 = FAIL
# Dependencies: bash, awk, sed, grep (no Python/Node required)
set -uo pipefail

# ---------------------------------------------------------------------------
# Setup
# ---------------------------------------------------------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

if [ $# -lt 1 ]; then
    echo "FAIL: Usage: $0 <path-to-artifact.md>" >&2
    exit 1
fi

FILEPATH="$1"

# Resolve to absolute path if relative
if [[ "$FILEPATH" != /* ]]; then
    FILEPATH="$PROJECT_ROOT/$FILEPATH"
fi

if [ ! -f "$FILEPATH" ]; then
    echo "FAIL: File not found: $FILEPATH" >&2
    exit 1
fi

# Relative path from project root for type detection
RELPATH="${FILEPATH#"$PROJECT_ROOT"/}"

errors=()

# ---------------------------------------------------------------------------
# Determine artifact type from file location
# ---------------------------------------------------------------------------
ARTIFACT_TYPE=""
case "$RELPATH" in
    knowledge/signals/*)          ARTIFACT_TYPE="signal" ;;
    knowledge/research/*)         ARTIFACT_TYPE="research_dossier" ;;
    knowledge/proposals/*)        ARTIFACT_TYPE="proposal" ;;
    *)
        echo "FAIL: Cannot determine artifact type from path: $RELPATH"
        echo "  Expected: knowledge/signals/*, knowledge/research/*, or knowledge/proposals/*"
        exit 1
        ;;
esac

# ---------------------------------------------------------------------------
# Extract frontmatter
# ---------------------------------------------------------------------------
FRONTMATTER=$(awk '/^---$/ { n++; next } n==1 { print } n>=2 { exit }' "$FILEPATH")

if [ -z "$FRONTMATTER" ]; then
    echo "FAIL: No YAML frontmatter found (expected --- delimiters)"
    exit 1
fi

# ---------------------------------------------------------------------------
# Helper functions
# ---------------------------------------------------------------------------
yaml_val() {
    local key="$1"
    echo "$FRONTMATTER" | sed -n "s/^${key}:[[:space:]]*//p" | sed 's/^"\(.*\)"$/\1/' | sed "s/^'\(.*\)'$/\1/" | head -1
}

require_field() {
    local key="$1"
    local val
    val=$(yaml_val "$key")
    if [ -z "$val" ]; then
        errors+=("Missing required field: $key")
        return 1
    fi
    echo "$val"
}

check_enum() {
    local key="$1"
    shift
    local allowed=("$@")
    local val
    val=$(yaml_val "$key")
    if [ -z "$val" ]; then
        return 0  # Missing field is caught by require_field
    fi
    local found=false
    for a in "${allowed[@]}"; do
        if [ "$val" = "$a" ]; then
            found=true
            break
        fi
    done
    if [ "$found" = false ]; then
        errors+=("Invalid value for $key: '$val' (allowed: ${allowed[*]})")
    fi
}

check_confidence() {
    local val
    val=$(yaml_val "confidence")
    if [ -z "$val" ]; then
        return 0  # Missing is caught by require_field
    fi
    # Validate it's a number between 0.0 and 1.0
    if ! echo "$val" | grep -qE '^[0-1](\.[0-9]+)?$|^0$|^1$'; then
        errors+=("Invalid confidence value: '$val' (must be 0.0 to 1.0)")
        return
    fi
    # Check if > 1
    if awk "BEGIN { exit ($val > 1.0 || $val < 0.0) ? 0 : 1 }"; then
        errors+=("Confidence out of range: '$val' (must be 0.0 to 1.0)")
    fi
}

check_date() {
    local key="$1"
    local val
    val=$(yaml_val "$key")
    if [ -z "$val" ]; then
        return 0  # Missing is caught by require_field
    fi
    if ! echo "$val" | grep -qE '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'; then
        errors+=("Invalid date format for $key: '$val' (expected YYYY-MM-DD)")
    fi
}

require_list_field() {
    local key="$1"
    if ! echo "$FRONTMATTER" | grep -q "^${key}:"; then
        errors+=("Missing required field: $key")
        return 1
    fi
    return 0
}

check_section() {
    local heading="$1"
    if ! grep -q "^## ${heading}$" "$FILEPATH" && ! grep -q "^## ${heading}[[:space:]]*$" "$FILEPATH"; then
        errors+=("Missing required section: ## $heading")
    fi
}

# ---------------------------------------------------------------------------
# Validate common fields
# ---------------------------------------------------------------------------
require_field "title" > /dev/null
require_field "domain" > /dev/null
require_field "status" > /dev/null

# Confidence field: proposals use feasibility_score, others use confidence
if [ "$ARTIFACT_TYPE" = "proposal" ]; then
    require_field "feasibility_score" > /dev/null
else
    require_field "confidence" > /dev/null
    check_confidence
fi

# ---------------------------------------------------------------------------
# Validate type-specific fields and sections
# ---------------------------------------------------------------------------
case "$ARTIFACT_TYPE" in
    signal)
        require_field "signal_type" > /dev/null
        check_enum "signal_type" market_gap pain_point trend tech_enabler regulatory_change competitor_weakness unmet_need
        require_field "date_observed" > /dev/null
        check_date "date_observed"
        require_field "source" > /dev/null
        check_enum "status" raw validated researching stale dismissed

        check_section "Signal"
        check_section "Evidence"
        check_section "Opportunity Hypothesis"
        ;;

    research_dossier)
        require_field "dimension" > /dev/null
        check_enum "dimension" market_size competitors regulatory tech_landscape social_sentiment demographics supply_chain
        require_field "date_researched" > /dev/null
        check_date "date_researched"
        require_field "last_updated" > /dev/null
        check_date "last_updated"
        require_field "sources_count" > /dev/null
        check_enum "status" in_progress complete needs_refresh stale

        check_section "Executive Summary"
        check_section "Key Findings"
        check_section "Data Points"
        check_section "Sources"
        check_section "Gaps & Uncertainties"
        ;;

    proposal)
        require_field "revenue_model" > /dev/null
        check_enum "revenue_model" saas marketplace api content services licensing hardware hybrid
        require_field "effort_level" > /dev/null
        check_enum "effort_level" solo_weekend solo_month solo_quarter small_team_quarter small_team_year funded_venture
        require_field "capital_required" > /dev/null
        check_enum "capital_required" bootstrap_0 minimal_1k moderate_10k significant_50k venture_250k_plus
        require_field "feasibility_score" > /dev/null
        require_field "research_snapshot_date" > /dev/null
        check_date "research_snapshot_date"
        require_list_field "research_refs"
        check_enum "status" draft under_review scored accepted archived rejected

        check_section "Executive Summary"
        check_section "Product / Service Definition"
        check_section "Target Market"
        check_section "Revenue Model"
        check_section "Cost Analysis"
        check_section "Competitive Landscape"
        check_section "Timeline & Milestones"
        check_section "Risk Assessment"
        check_section "Effort Estimation"
        check_section "Technology Stack"
        check_section "Open Questions"
        ;;
esac

# ---------------------------------------------------------------------------
# Report results
# ---------------------------------------------------------------------------
if [ ${#errors[@]} -eq 0 ]; then
    echo "PASS: $RELPATH ($ARTIFACT_TYPE)"
    exit 0
else
    echo "FAIL: $RELPATH ($ARTIFACT_TYPE) — ${#errors[@]} error(s):"
    for err in "${errors[@]}"; do
        echo "  - $err"
    done
    exit 1
fi
