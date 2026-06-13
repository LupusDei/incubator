#!/usr/bin/env bash
# smoke-test-pipeline.sh — End-to-end pipeline smoke test
# Validates index.json consistency, artifact schema compliance,
# domain state tracking, and pipeline transition logic.
#
# Usage: scripts/smoke-test-pipeline.sh [--domain=<name>] [--verbose]
# Exit code: 0 = ALL PASS, 1 = FAILURES DETECTED
set -uo pipefail

# ---------------------------------------------------------------------------
# Setup
# ---------------------------------------------------------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
KNOWLEDGE_DIR="$PROJECT_ROOT/knowledge"
INDEX_FILE="$KNOWLEDGE_DIR/index.json"
DOMAINS_FILE="$PROJECT_ROOT/pipeline/domains.yaml"
VALIDATE_SCRIPT="$SCRIPT_DIR/validate-artifact.sh"
BUILD_INDEX_SCRIPT="$SCRIPT_DIR/build-index.sh"

VERBOSE=false
FILTER_DOMAIN=""
PASS_COUNT=0
FAIL_COUNT=0
WARN_COUNT=0

# Parse arguments
for arg in "$@"; do
    case "$arg" in
        --domain=*) FILTER_DOMAIN="${arg#--domain=}" ;;
        --verbose)  VERBOSE=true ;;
        *)          echo "Unknown argument: $arg"; exit 1 ;;
    esac
done

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------
pass() {
    PASS_COUNT=$((PASS_COUNT + 1))
    echo "  PASS: $1"
}

fail() {
    FAIL_COUNT=$((FAIL_COUNT + 1))
    echo "  FAIL: $1"
}

warn() {
    WARN_COUNT=$((WARN_COUNT + 1))
    echo "  WARN: $1"
}

section() {
    echo ""
    echo "=== $1 ==="
}

verbose() {
    if [ "$VERBOSE" = true ]; then
        echo "       $1"
    fi
}

# ---------------------------------------------------------------------------
# Test 1: Required files exist
# ---------------------------------------------------------------------------
section "1. Required Files"

for f in "$DOMAINS_FILE" "$VALIDATE_SCRIPT" "$BUILD_INDEX_SCRIPT"; do
    relpath="${f#"$PROJECT_ROOT"/}"
    if [ -f "$f" ]; then
        pass "$relpath exists"
    else
        fail "$relpath missing"
    fi
done

for d in "$KNOWLEDGE_DIR/signals" "$KNOWLEDGE_DIR/research" "$KNOWLEDGE_DIR/proposals"; do
    relpath="${d#"$PROJECT_ROOT"/}"
    if [ -d "$d" ]; then
        pass "$relpath/ directory exists"
    else
        fail "$relpath/ directory missing"
    fi
done

# ---------------------------------------------------------------------------
# Test 2: build-index.sh runs successfully
# ---------------------------------------------------------------------------
section "2. Index Build"

build_output=$("$BUILD_INDEX_SCRIPT" 2>&1)
build_exit=$?

if [ $build_exit -eq 0 ]; then
    pass "build-index.sh exits 0"
    verbose "$build_output"
else
    fail "build-index.sh exits $build_exit"
    echo "       $build_output"
fi

# ---------------------------------------------------------------------------
# Test 3: index.json is valid JSON with correct structure
# ---------------------------------------------------------------------------
section "3. Index Consistency"

if [ ! -f "$INDEX_FILE" ]; then
    fail "index.json does not exist after build"
else
    pass "index.json exists"

    # Valid JSON check (use python if available, else basic check)
    if command -v python3 &>/dev/null; then
        if python3 -c "import json; json.load(open('$INDEX_FILE'))" 2>/dev/null; then
            pass "index.json is valid JSON"
        else
            fail "index.json is not valid JSON"
        fi

        # Structure validation via python
        validation_output=$(python3 <<PYEOF
import json, sys

with open("$INDEX_FILE") as f:
    index = json.load(f)

if not isinstance(index, list):
    print("FAIL:index is not a JSON array")
    sys.exit(0)

print(f"INFO:index contains {len(index)} entries")

required_common = ["path", "type", "title", "domain", "confidence", "status", "date"]
valid_types = {"signal", "research_dossier", "proposal"}
errors = []
warnings = []

for i, entry in enumerate(index):
    # Check required fields
    for field in required_common:
        if field not in entry:
            errors.append(f"Entry {i} ({entry.get('path','?')}): missing field '{field}'")

    # Check type enum
    etype = entry.get("type", "")
    if etype not in valid_types:
        errors.append(f"Entry {i}: invalid type '{etype}'")

    # Check type-specific fields
    if etype == "signal" and "signal_type" not in entry:
        warnings.append(f"Entry {i} ({entry.get('path','?')}): signal missing 'signal_type'")
    if etype == "research_dossier" and "dimension" not in entry:
        warnings.append(f"Entry {i} ({entry.get('path','?')}): dossier missing 'dimension'")
    if etype == "proposal":
        for pf in ["revenue_model", "effort_level"]:
            if pf not in entry:
                warnings.append(f"Entry {i} ({entry.get('path','?')}): proposal missing '{pf}'")

    # Check file exists
    import os
    full_path = os.path.join("$PROJECT_ROOT", entry.get("path", ""))
    if not os.path.isfile(full_path):
        errors.append(f"Entry {i}: file does not exist: {entry.get('path')}")

    # Check confidence range
    conf = entry.get("confidence", 0)
    if isinstance(conf, (int, float)):
        if conf < 0 or conf > 1:
            errors.append(f"Entry {i}: confidence {conf} out of range [0,1]")

for e in errors:
    print(f"ERROR:{e}")
for w in warnings:
    print(f"WARN:{w}")

if not errors:
    print("OK:all entries structurally valid")
PYEOF
)
        while IFS= read -r line; do
            case "$line" in
                INFO:*)  verbose "${line#INFO:}" ;;
                OK:*)    pass "${line#OK:}" ;;
                ERROR:*) fail "${line#ERROR:}" ;;
                WARN:*)  warn "${line#WARN:}" ;;
            esac
        done <<< "$validation_output"
    else
        # Fallback: basic check without python
        if head -1 "$INDEX_FILE" | grep -q '^\['; then
            pass "index.json starts with [ (likely valid array)"
        else
            fail "index.json does not start with [ (not a JSON array)"
        fi
    fi
fi

# ---------------------------------------------------------------------------
# Test 4: All artifacts pass schema validation
# ---------------------------------------------------------------------------
section "4. Artifact Schema Validation"

artifact_files=()
while IFS= read -r f; do
    artifact_files+=("$f")
done < <(find "$KNOWLEDGE_DIR" -name '*.md' -not -path '*/samples/*' 2>/dev/null | sort)

if [ ${#artifact_files[@]} -eq 0 ]; then
    warn "No artifact files found in knowledge/"
else
    for artifact in "${artifact_files[@]}"; do
        relpath="${artifact#"$PROJECT_ROOT"/}"

        # Filter by domain if specified
        if [ -n "$FILTER_DOMAIN" ]; then
            # Extract domain from frontmatter
            artifact_domain=$(awk '/^---$/ { n++; next } n==1 { print } n>=2 { exit }' "$artifact" | sed -n 's/^domain:[[:space:]]*//p' | sed 's/^"\(.*\)"$/\1/' | head -1)
            if [ "$artifact_domain" != "$FILTER_DOMAIN" ]; then
                verbose "Skipping $relpath (domain: $artifact_domain)"
                continue
            fi
        fi

        val_output=$("$VALIDATE_SCRIPT" "$artifact" 2>&1)
        val_exit=$?

        if [ $val_exit -eq 0 ]; then
            pass "$relpath passes schema validation"
        else
            fail "$relpath fails schema validation"
            echo "       $val_output"
        fi
    done
fi

# ---------------------------------------------------------------------------
# Test 5: Index ↔ Filesystem consistency
# ---------------------------------------------------------------------------
section "5. Index-Filesystem Consistency"

if [ -f "$INDEX_FILE" ] && command -v python3 &>/dev/null; then
    consistency_output=$(python3 <<PYEOF
import json, os, glob

project_root = "$PROJECT_ROOT"
knowledge_dir = "$KNOWLEDGE_DIR"

with open("$INDEX_FILE") as f:
    index = json.load(f)

# Files in index
indexed_paths = set(entry["path"] for entry in index)

# Files on disk (excluding samples/)
disk_files = set()
for pattern in ["signals/*.md", "research/**/*.md", "proposals/*.md"]:
    for fpath in glob.glob(os.path.join(knowledge_dir, pattern), recursive=True):
        relpath = os.path.relpath(fpath, project_root)
        disk_files.add(relpath)

# Remove .gitkeep equivalent paths
disk_files = {f for f in disk_files if not f.endswith('.gitkeep')}

# Check for files in index but not on disk
phantom = indexed_paths - disk_files
for p in phantom:
    print(f"ERROR:Phantom index entry (no file): {p}")

# Check for files on disk but not in index
orphan = disk_files - indexed_paths
for p in orphan:
    print(f"WARN:Orphan file (not in index): {p}")

if not phantom and not orphan:
    print("OK:Index and filesystem are in sync")
elif not phantom:
    print(f"OK:No phantom entries ({len(orphan)} orphan files — rebuild index to fix)")
PYEOF
)
    while IFS= read -r line; do
        case "$line" in
            OK:*)    pass "${line#OK:}" ;;
            ERROR:*) fail "${line#ERROR:}" ;;
            WARN:*)  warn "${line#WARN:}" ;;
        esac
    done <<< "$consistency_output"
else
    warn "Skipping index-filesystem consistency (requires python3)"
fi

# ---------------------------------------------------------------------------
# Test 6: domains.yaml structure and state tracking
# ---------------------------------------------------------------------------
section "6. Domain Configuration Integrity"

if [ ! -f "$DOMAINS_FILE" ]; then
    fail "pipeline/domains.yaml does not exist"
else
    pass "pipeline/domains.yaml exists"

    if command -v python3 &>/dev/null; then
        domain_output=$(python3 <<PYEOF
import sys
try:
    import yaml
except ImportError:
    # Fallback: basic YAML parsing
    print("WARN:PyYAML not installed — using basic checks only")
    sys.exit(0)

with open("$DOMAINS_FILE") as f:
    config = yaml.safe_load(f)

# Check top-level keys
required_keys = ["thresholds", "rotation", "domains"]
for key in required_keys:
    if key not in config:
        print(f"ERROR:Missing top-level key: {key}")

# Validate thresholds
thresholds = config.get("thresholds", {})
for transition in ["discover_to_research", "research_to_synthesize", "synthesize_to_score"]:
    if transition not in thresholds:
        print(f"ERROR:Missing threshold: {transition}")
    else:
        print(f"OK:Threshold '{transition}' configured")

# Validate rotation
rotation = config.get("rotation", {})
strategy = rotation.get("strategy", "")
valid_strategies = ["round_robin", "priority_weighted_round_robin", "manual"]
if strategy in valid_strategies:
    print(f"OK:Rotation strategy '{strategy}' is valid")
else:
    print(f"ERROR:Invalid rotation strategy: '{strategy}'")

if "skip_if_run_within_hours" in rotation:
    hours = rotation["skip_if_run_within_hours"]
    if isinstance(hours, (int, float)) and hours > 0:
        print(f"OK:Skip-if-run-within-hours = {hours}")
    else:
        print(f"ERROR:Invalid skip_if_run_within_hours: {hours}")

# Validate domains
domains = config.get("domains", [])
if not isinstance(domains, list) or len(domains) == 0:
    print("ERROR:No domains configured")
else:
    print(f"INFO:Found {len(domains)} domains")

    valid_stages = [None, "discover", "research", "synthesize", "score", "complete"]
    enabled_count = 0

    for d in domains:
        name = d.get("name", "???")
        filter_domain = "$FILTER_DOMAIN"
        if filter_domain and name != filter_domain:
            continue

        # Required fields
        for field in ["name", "priority", "enabled", "tags", "state"]:
            if field not in d:
                print(f"ERROR:Domain '{name}' missing field: {field}")

        if d.get("enabled"):
            enabled_count += 1

        # Validate state sub-fields
        state = d.get("state", {})
        if not isinstance(state, dict):
            print(f"ERROR:Domain '{name}' state is not a dict")
            continue

        for sf in ["current_stage", "last_run", "run_count", "last_error"]:
            if sf not in state:
                print(f"ERROR:Domain '{name}' state missing field: {sf}")

        stage = state.get("current_stage")
        if stage not in valid_stages:
            print(f"ERROR:Domain '{name}' has invalid current_stage: {stage}")

        run_count = state.get("run_count", -1)
        if not isinstance(run_count, int) or run_count < 0:
            print(f"ERROR:Domain '{name}' has invalid run_count: {run_count}")

        print(f"OK:Domain '{name}' — priority={d.get('priority')}, enabled={d.get('enabled')}, stage={stage}, runs={run_count}")

    if not filter_domain:
        if enabled_count > 0:
            print(f"OK:{enabled_count} domains enabled")
        else:
            print("ERROR:No domains enabled")
PYEOF
)
        while IFS= read -r line; do
            case "$line" in
                INFO:*)  verbose "${line#INFO:}" ;;
                OK:*)    pass "${line#OK:}" ;;
                ERROR:*) fail "${line#ERROR:}" ;;
                WARN:*)  warn "${line#WARN:}" ;;
            esac
        done <<< "$domain_output"
    else
        # Fallback: basic grep checks
        if grep -q "^thresholds:" "$DOMAINS_FILE"; then
            pass "domains.yaml contains thresholds section"
        else
            fail "domains.yaml missing thresholds section"
        fi

        if grep -q "^rotation:" "$DOMAINS_FILE"; then
            pass "domains.yaml contains rotation section"
        else
            fail "domains.yaml missing rotation section"
        fi

        if grep -q "^domains:" "$DOMAINS_FILE"; then
            pass "domains.yaml contains domains section"
        else
            fail "domains.yaml missing domains section"
        fi

        domain_count=$(grep -c "^  - name:" "$DOMAINS_FILE" || true)
        if [ "$domain_count" -gt 0 ]; then
            pass "$domain_count domains configured"
        else
            fail "No domains configured"
        fi
    fi
fi

# ---------------------------------------------------------------------------
# Test 7: Pipeline transition logic validation
# ---------------------------------------------------------------------------
section "7. Pipeline Transition Logic"

if [ -f "$INDEX_FILE" ] && [ -f "$DOMAINS_FILE" ] && command -v python3 &>/dev/null; then
    transition_output=$(python3 <<PYEOF
import json, sys

try:
    import yaml
except ImportError:
    print("WARN:PyYAML not installed — skipping transition logic checks")
    sys.exit(0)

with open("$INDEX_FILE") as f:
    index = json.load(f)

with open("$DOMAINS_FILE") as f:
    config = yaml.safe_load(f)

thresholds = config.get("thresholds", {})
d2r = thresholds.get("discover_to_research", {})
r2s = thresholds.get("research_to_synthesize", {})
s2sc = thresholds.get("synthesize_to_score", {})

min_signals = d2r.get("min_signals", 5)
min_signal_conf = d2r.get("min_avg_confidence", 0.5)
min_dossiers = r2s.get("min_dossiers", 3)
min_dossier_conf = r2s.get("min_avg_confidence", 0.5)

domains = config.get("domains", [])

filter_domain = "$FILTER_DOMAIN"

for d in domains:
    name = d.get("name", "???")
    if filter_domain and name != filter_domain:
        continue
    if not d.get("enabled"):
        continue

    # Count artifacts
    signals = [e for e in index if e["domain"] == name and e["type"] == "signal"]
    dossiers = [e for e in index if e["domain"] == name and e["type"] == "research_dossier"]
    proposals = [e for e in index if e["domain"] == name and e["type"] == "proposal"]

    sig_count = len(signals)
    sig_conf = sum(e.get("confidence", 0) for e in signals) / len(signals) if signals else 0
    dos_count = len(dossiers)
    dos_conf = sum(e.get("confidence", 0) for e in dossiers) / len(dossiers) if dossiers else 0
    prop_count = len(proposals)
    prop_statuses = [e.get("status", "") for e in proposals]

    # Determine expected next stage
    if sig_count < min_signals or sig_conf < min_signal_conf:
        expected = "discover"
    elif dos_count < min_dossiers or dos_conf < min_dossier_conf:
        expected = "research"
    elif prop_count == 0:
        expected = "synthesize"
    elif "draft" in prop_statuses:
        expected = "score"
    else:
        expected = "complete"

    state = d.get("state", {})
    current = state.get("current_stage")

    print(f"OK:Domain '{name}': signals={sig_count} (conf={sig_conf:.2f}), dossiers={dos_count} (conf={dos_conf:.2f}), proposals={prop_count} -> next_stage={expected}")

    # Validate state consistency
    stage_order = [None, "discover", "research", "synthesize", "score", "complete"]
    if current is not None and current in stage_order:
        current_idx = stage_order.index(current)
        expected_idx = stage_order.index(expected)
        # Current stage should be <= expected stage (you can't be ahead of where artifacts say you are)
        if current_idx > expected_idx:
            print(f"WARN:Domain '{name}': current_stage '{current}' is ahead of artifact-derived next_stage '{expected}' — possible stale state")

PYEOF
)
    while IFS= read -r line; do
        case "$line" in
            OK:*)    pass "${line#OK:}" ;;
            ERROR:*) fail "${line#ERROR:}" ;;
            WARN:*)  warn "${line#WARN:}" ;;
        esac
    done <<< "$transition_output"
else
    warn "Skipping transition logic checks (requires python3 + PyYAML)"
fi

# ---------------------------------------------------------------------------
# Summary
# ---------------------------------------------------------------------------
section "SUMMARY"

total=$((PASS_COUNT + FAIL_COUNT + WARN_COUNT))
echo ""
echo "  Total checks: $total"
echo "  Passed:       $PASS_COUNT"
echo "  Failed:       $FAIL_COUNT"
echo "  Warnings:     $WARN_COUNT"
echo ""

if [ $FAIL_COUNT -gt 0 ]; then
    echo "  RESULT: FAIL ($FAIL_COUNT failures)"
    exit 1
else
    if [ $WARN_COUNT -gt 0 ]; then
        echo "  RESULT: PASS with warnings"
    else
        echo "  RESULT: ALL PASS"
    fi
    exit 0
fi
