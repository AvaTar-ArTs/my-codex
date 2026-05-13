#!/bin/bash
# restore-from-manifest.sh - Restore deleted items from cleanup manifest
# Usage: restore-from-manifest.sh --from cleanup-manifest.csv [--item notebooklm-backup|--all]

set -euo pipefail

MANIFEST_FILE=""
RESTORE_ITEM=""
RESTORE_ALL=false
VERBOSE=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --from)
            MANIFEST_FILE="$2"
            shift 2
            ;;
        --item)
            RESTORE_ITEM="$2"
            shift 2
            ;;
        --all)
            RESTORE_ALL=true
            shift
            ;;
        --verbose)
            VERBOSE=true
            shift
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

# Verify manifest exists
if [[ ! -f "$MANIFEST_FILE" ]]; then
    echo "Error: Manifest file not found: $MANIFEST_FILE"
    exit 1
fi

# Verify at least one restore option was specified
if [[ -z "$RESTORE_ITEM" ]] && [[ "$RESTORE_ALL" == false ]]; then
    echo "Error: Specify --item <name> or --all"
    exit 1
fi

# Function to restore single item
restore_item() {
    local path="$1"
    local item_name="$2"
    local type="$3"
    local restore_cmd="$4"

    # Parse the restore command if it's a git command
    if [[ "$restore_cmd" =~ git ]]; then
        echo "Restoring $item_name via git: $restore_cmd"
        if [[ "$VERBOSE" == true ]]; then
            eval "$restore_cmd"
        else
            eval "$restore_cmd" > /dev/null 2>&1
        fi
    elif [[ "$restore_cmd" =~ tar ]]; then
        echo "Restoring $item_name from archive: $restore_cmd"
        if [[ "$VERBOSE" == true ]]; then
            eval "$restore_cmd"
        else
            eval "$restore_cmd" > /dev/null 2>&1
        fi
    else
        # Manual restore path
        if [[ -d "$path" ]]; then
            echo "✓ $item_name already exists at $path"
            return 0
        else
            echo "✗ Cannot restore $item_name: path $path not found in git history or archives"
            return 1
        fi
    fi

    if [[ -d "$path" ]]; then
        echo "✓ Successfully restored $item_name"
        return 0
    else
        echo "✗ Failed to restore $item_name"
        return 1
    fi
}

# Process manifest
success_count=0
fail_count=0

# Read CSV (skip header)
while IFS=',' read -r path type size_bytes timestamp reason restore_cmd; do
    # Skip header line
    if [[ "$path" == "path" ]]; then
        continue
    fi

    item_name=$(basename "$path")

    # Check if this is the item we're looking for
    if [[ "$RESTORE_ALL" == true ]] || [[ "$item_name" == "$RESTORE_ITEM" ]]; then
        echo ""
        echo "Processing: $item_name"
        echo "  Type: $type"
        echo "  Size: $size_bytes bytes"
        echo "  Removed: $timestamp"
        echo "  Reason: $reason"

        if restore_item "$path" "$item_name" "$type" "$restore_cmd"; then
            (( success_count++ ))
        else
            (( fail_count++ ))
        fi

        # If restoring single item, stop after finding it
        if [[ "$RESTORE_ALL" == false ]]; then
            break
        fi
    fi
done < "$MANIFEST_FILE"

echo ""
echo "========================================"
echo "Restoration Summary:"
echo "  Successful: $success_count"
echo "  Failed: $fail_count"
echo "========================================"

if [[ $fail_count -gt 0 ]]; then
    exit 1
fi
