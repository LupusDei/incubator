#!/usr/bin/env bash
# build-index.sh — Scans knowledge/ for markdown artifacts, builds knowledge/index.json
# Dependencies: bash, awk, sed (no Python/Node required)
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
KNOWLEDGE_DIR="$PROJECT_ROOT/knowledge"
OUTPUT="$KNOWLEDGE_DIR/index.json"

# Ensure knowledge directory exists
if [ ! -d "$KNOWLEDGE_DIR" ]; then
    mkdir -p "$KNOWLEDGE_DIR"
    echo "[]" > "$OUTPUT"
    echo "Indexed 0 artifacts -> $OUTPUT"
    exit 0
fi

# Collect all .md files, excluding samples/ directories
files=()
while IFS= read -r f; do
    files+=("$f")
done < <(find "$KNOWLEDGE_DIR" -name '*.md' -not -path '*/samples/*' | sort)

if [ ${#files[@]} -eq 0 ]; then
    echo "[]" > "$OUTPUT"
    echo "Indexed 0 artifacts -> $OUTPUT"
    exit 0
fi

count=0
first=true

echo "[" > "$OUTPUT"

# --- Helper: extract a YAML scalar value by key (uses $frontmatter from caller scope) ---
yaml_val() {
    local key="$1"
    echo "$frontmatter" | sed -n "s/^${key}:[[:space:]]*//p" | sed 's/^"\(.*\)"$/\1/' | sed "s/^'\(.*\)'$/\1/" | head -1
}

# --- Helper: extract a YAML array as JSON array ---
yaml_array() {
    local key="$1"
    local line
    line=$(echo "$frontmatter" | sed -n "s/^${key}:[[:space:]]*//p" | head -1)
    if [ -z "$line" ]; then
        echo "null"
        return
    fi
    # Handle inline array: [tag1, tag2, tag3]
    if echo "$line" | grep -q '^\['; then
        # Parse inline YAML array to JSON array
        echo "$line" | sed 's/\[/["/; s/\]/"]/' | sed 's/,[[:space:]]*/", "/g'
        return
    fi
    echo "null"
}

for filepath in "${files[@]}"; do
    relpath="${filepath#"$PROJECT_ROOT"/}"

    # --- Extract YAML frontmatter (between first --- and second ---) ---
    frontmatter=$(awk '/^---$/ { n++; next } n==1 { print } n>=2 { exit }' "$filepath")

    if [ -z "$frontmatter" ]; then
        echo "WARNING: Skipping $relpath — no YAML frontmatter found" >&2
        continue
    fi

    # --- Determine artifact type from file path ---
    artifact_type=""
    case "$relpath" in
        knowledge/signals/*)          artifact_type="signal" ;;
        knowledge/research/*)         artifact_type="research_dossier" ;;
        knowledge/proposals/*)        artifact_type="proposal" ;;
        *)
            echo "WARNING: Skipping $relpath — unknown artifact type (not in signals/, research/, or proposals/)" >&2
            continue
            ;;
    esac

    # --- Extract common fields ---
    title=$(yaml_val "title")
    domain=$(yaml_val "domain")
    # Proposals use feasibility_score instead of confidence
    if [ "$artifact_type" = "proposal" ]; then
        confidence=$(yaml_val "feasibility_score")
    else
        confidence=$(yaml_val "confidence")
    fi
    status=$(yaml_val "status")
    tags=$(yaml_array "tags")

    # --- Extract type-specific date field ---
    date_val=""
    case "$artifact_type" in
        signal)           date_val=$(yaml_val "date_observed") ;;
        research_dossier) date_val=$(yaml_val "date_researched") ;;
        proposal)         date_val=$(yaml_val "research_snapshot_date") ;;
    esac

    # --- Build JSON entry ---
    if [ "$first" = true ]; then
        first=false
    else
        echo "," >> "$OUTPUT"
    fi

    # Build the JSON object as a single string
    json="  {\n"
    json="${json}    \"path\": \"$relpath\",\n"
    json="${json}    \"type\": \"$artifact_type\",\n"
    json="${json}    \"title\": \"$title\",\n"
    json="${json}    \"domain\": \"$domain\",\n"
    json="${json}    \"confidence\": ${confidence:-0},\n"
    json="${json}    \"status\": \"$status\",\n"
    json="${json}    \"date\": \"$date_val\""

    # Add tags if present
    if [ "$tags" != "null" ]; then
        json="${json},\n    \"tags\": $tags"
    fi

    # Add type-specific fields
    case "$artifact_type" in
        signal)
            signal_type=$(yaml_val "signal_type")
            json="${json},\n    \"signal_type\": \"$signal_type\""
            ;;
        research_dossier)
            dimension=$(yaml_val "dimension")
            json="${json},\n    \"dimension\": \"$dimension\""
            ;;
        proposal)
            revenue_model=$(yaml_val "revenue_model")
            effort_level=$(yaml_val "effort_level")
            json="${json},\n    \"revenue_model\": \"$revenue_model\",\n    \"effort_level\": \"$effort_level\""
            ;;
    esac

    json="${json}\n  }"
    printf '%b' "$json" >> "$OUTPUT"

    count=$((count + 1))
done

echo "]" >> "$OUTPUT"

echo "Indexed $count artifacts -> $OUTPUT"
