#!/bin/bash
# audit-ecosystem.sh - Analyze tools for duplicates, backups, and waste
# Usage: audit-ecosystem.sh --tools claude,cursor [--config config.yaml] [--output audit-report.json]

set -euo pipefail

# Detect script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Parse arguments
TOOLS=""
CONFIG_FILE=""
OUTPUT_FILE="audit-report.json"

while [[ $# -gt 0 ]]; do
    case $1 in
        --tools)
            TOOLS="$2"
            shift 2
            ;;
        --config)
            CONFIG_FILE="$2"
            shift 2
            ;;
        --output)
            OUTPUT_FILE="$2"
            shift 2
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

# Helper: Get tool paths by name
get_skills_path() {
    case "$1" in
        claude) echo "$HOME/.claude/skills" ;;
        cursor) echo "$HOME/.cursor/skills" ;;
        gemini) echo "$HOME/.gemini/extensions" ;;
        *) echo "" ;;
    esac
}

get_plugins_path() {
    case "$1" in
        claude) echo "$HOME/.claude/plugins/cache" ;;
        cursor) echo "$HOME/.cursor/plugins/cache" ;;
        gemini) echo "$HOME/.gemini/extensions" ;;
        *) echo "" ;;
    esac
}

# Helper: Get size in bytes
get_size() {
    local path="$1"
    if [[ -d "$path" ]]; then
        du -sb "$path" 2>/dev/null | awk '{print $1}' || echo "0"
    elif [[ -f "$path" ]]; then
        stat -f%z "$path" 2>/dev/null || echo "0"
    else
        echo "0"
    fi
}

# Helper: Convert bytes to human-readable
human_readable() {
    local bytes=$1
    if (( bytes < 1024 )); then
        echo "${bytes}B"
    elif (( bytes < 1048576 )); then
        echo "$(( bytes / 1024 ))KB"
    elif (( bytes < 1073741824 )); then
        echo "$(( bytes / 1048576 ))MB"
    else
        echo "$(( bytes / 1073741824 ))GB"
    fi
}

# Helper: Detect backup/archive patterns
is_backup() {
    local item="$1"
    if [[ "$item" =~ -backup ]]; then
        echo "backup"
    elif [[ "$item" =~ \.tar\.gz$ ]] || [[ "$item" =~ \.zip$ ]]; then
        echo "archive"
    elif [[ "$item" =~ \.bak$ ]]; then
        echo "backup"
    elif [[ "$item" =~ _old$ ]] || [[ "$item" =~ _deprecated$ ]]; then
        echo "deprecated"
    else
        echo "none"
    fi
}

# Analyze tool
analyze_tool() {
    local tool=$1
    local skills_path=$2
    local plugins_path=$3

    local duplicates_json=""
    local backups_json=""
    local total_waste=0

    # Analyze skills
    if [[ -d "$skills_path" ]]; then
        while IFS= read -r -d '' skill_dir; do
            local skill_name=$(basename "$skill_dir")
            local backup_type=$(is_backup "$skill_name")
            local size=$(get_size "$skill_dir")

            if [[ "$backup_type" != "none" ]]; then
                if [[ -n "$backups_json" ]]; then
                    backups_json="$backups_json,"
                fi
                backups_json="$backups_json {\"path\": \"$skill_dir\", \"name\": \"$skill_name\", \"type\": \"$backup_type\", \"size_bytes\": $size, \"size_human\": \"$(human_readable "$size")\"}"
                (( total_waste += size ))
            fi
        done < <(find "$skills_path" -mindepth 1 -maxdepth 1 -type d -print0 2>/dev/null)
    fi

    # Analyze plugins
    if [[ -d "$plugins_path" ]]; then
        while IFS= read -r -d '' plugin_dir; do
            local plugin_name=$(basename "$plugin_dir")
            local backup_type=$(is_backup "$plugin_name")
            local size=$(get_size "$plugin_dir")

            if [[ "$backup_type" != "none" ]]; then
                if [[ -n "$backups_json" ]]; then
                    backups_json="$backups_json,"
                fi
                backups_json="$backups_json {\"path\": \"$plugin_dir\", \"name\": \"$plugin_name\", \"type\": \"$backup_type\", \"size_bytes\": $size, \"size_human\": \"$(human_readable "$size")\"}"
                (( total_waste += size ))
            fi
        done < <(find "$plugins_path" -mindepth 1 -maxdepth 1 -type d -print0 2>/dev/null)
    fi

    # Output JSON for this tool
    echo "    \"$tool\": {"
    echo "      \"duplicates\": ["
    echo "$duplicates_json"
    echo "      ],"
    echo "      \"backups\": ["
    echo "$backups_json"
    echo "      ],"
    echo "      \"total_waste_bytes\": $total_waste,"
    echo "      \"total_waste_human\": \"$(human_readable "$total_waste")\""
    echo "    }"
}

# Start audit report
{
    echo "{"
    echo "  \"audit_timestamp\": \"$(date -u +%Y-%m-%dT%H:%M:%SZ)\","
    echo "  \"tools\": {"

    # Get list of tools (either specified or auto-detected)
    if [[ -z "$TOOLS" ]]; then
        # Auto-detect using detect-tools.sh
        TOOLS=$("$SCRIPT_DIR/detect-tools.sh" 2>/dev/null | grep '"tool"' | sed 's/.*"tool": "\([^"]*\)".*/\1/' | paste -sd ',' - || echo "claude")
    fi

    first=true

    # Replace commas with spaces for loop
    TOOLS_ARRAY="${TOOLS//,/ }"

    for tool in $TOOLS_ARRAY; do
        tool=$(echo "$tool" | xargs) # trim whitespace

        # Define paths based on tool
        skills_path=$(get_skills_path "$tool")
        plugins_path=$(get_plugins_path "$tool")

        if [[ -z "$skills_path" ]]; then
            continue
        fi

        if [[ "$first" == false ]]; then echo ","; fi
        analyze_tool "$tool" "$skills_path" "$plugins_path"
        first=false
    done

    echo "  }"
    echo "}"
} > "$OUTPUT_FILE"

echo "Audit complete. Report saved to: $OUTPUT_FILE"
