#!/bin/bash
# sync_rules.sh - Sync rules from all projects back to library
# Usage: ./sync_rules.sh [--all|--project /path/to/project]

set -e

LIBRARY_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )/.." && pwd )"
PROJECTS_DIR="$(dirname "$LIBRARY_DIR")"
REGISTRY_FILE="$PROJECTS_DIR/.project-registry.json"

# Colours
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo "======================================================================="
echo "CURSOR RULES SYNC"
echo "======================================================================="
echo ""

# This is a placeholder for the sync functionality
# Full implementation would:
# 1. Scan all projects for .cursor/rules
# 2. Compare with library
# 3. Identify new or updated rules
# 4. Prompt for categorisation
# 5. Copy to appropriate library location

echo -e "${YELLOW}⚠️  This is a placeholder script${NC}"
echo ""
echo "To sync rules manually:"
echo "1. Review changes in project .cursor directories"
echo "2. Copy new/updated rules to cursor_rules_library/rules/"
echo "3. Add proper frontmatter metadata"
echo "4. Categorise appropriately (global/tech_stacks/specialised)"
echo "5. Run: python3 $PROJECTS_DIR/scan_cursor_rules.py"
echo ""
echo "For a full automated sync, this script needs to be enhanced with:"
echo "- Frontmatter parsing"
echo "- Interactive categorisation prompts"
echo "- Duplicate detection"
echo "- Merge conflict resolution"
echo ""
echo "======================================================================="

