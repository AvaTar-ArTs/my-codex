#!/bin/bash
# detect-tools.sh - Scan system for installed AI tools and return their paths
# Usage: detect-tools.sh [--tools claude,cursor,gemini] [--config config.yaml]

set -euo pipefail

# Color output for readability
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Parse arguments
REQUESTED_TOOLS=""
CONFIG_FILE=""

while [[ $# -gt 0 ]]; do
    case $1 in
        --tools)
            REQUESTED_TOOLS="$2"
            shift 2
            ;;
        --config)
            CONFIG_FILE="$2"
            shift 2
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

# Function to get tool path by name
get_tool_base() {
    case "$1" in
        claude) echo "$HOME/.claude" ;;
        cursor) echo "$HOME/.cursor" ;;
        gemini) echo "$HOME/.gemini" ;;
        *) echo "" ;;
    esac
}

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

# Function to check if tool is installed
check_tool() {
    local tool=$1
    local base_path
    base_path=$(get_tool_base "$tool")

    if [[ -d "$base_path" ]]; then
        echo "true"
    else
        echo "false"
    fi
}

# Function to detect all tools
detect_all_tools() {
    local detected=""

    for tool in claude cursor gemini; do
        if [[ $(check_tool "$tool") == "true" ]]; then
            if [[ -n "$detected" ]]; then
                detected="$detected $tool"
            else
                detected="$tool"
            fi
        fi
    done

    echo "$detected"
}

# Main detection logic
if [[ -n "$REQUESTED_TOOLS" ]]; then
    # User specified tools
    TOOLS="$REQUESTED_TOOLS"
else
    # Auto-detect
    TOOLS=$(detect_all_tools)
fi

# Output JSON-compatible format
echo "{"
echo "  \"detected_tools\": ["

first=true
for tool in $TOOLS; do
    tool=$(echo "$tool" | xargs) # trim whitespace
    if [[ -z "$tool" ]]; then
        continue
    fi

    if [[ $(check_tool "$tool") == "true" ]]; then
        if [[ "$first" == false ]]; then
            echo ","
        fi

        base_path=$(get_tool_base "$tool")
        skills_path=$(get_skills_path "$tool")
        plugins_path=$(get_plugins_path "$tool")

        # Count items in each directory
        skills_count=0
        plugins_count=0

        if [[ -d "$skills_path" ]]; then
            skills_count=$(find "$skills_path" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l)
        fi

        if [[ -d "$plugins_path" ]]; then
            plugins_count=$(find "$plugins_path" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l)
        fi

        echo -n "    {
      \"tool\": \"$tool\",
      \"base_path\": \"$base_path\",
      \"skills_path\": \"$skills_path\",
      \"plugins_path\": \"$plugins_path\",
      \"skills_count\": $skills_count,
      \"plugins_count\": $plugins_count,
      \"installed\": true
    }"

        first=false
    fi
done

echo ""
echo "  ]"
echo "}"
