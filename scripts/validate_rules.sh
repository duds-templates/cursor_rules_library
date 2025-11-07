#!/bin/bash
# validate_rules.sh - Validate Cursor rules syntax and structure
# Usage: ./validate_rules.sh [--category <category>]

set -e

LIBRARY_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )/.." && pwd )"
RULES_DIR="$LIBRARY_DIR/rules"

# Colours
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

CATEGORY="${1}"

echo "======================================================================="
echo "CURSOR RULES VALIDATION"
echo "======================================================================="
echo ""

TOTAL=0
VALID=0
WARNINGS=0
ERRORS=0

validate_rule_file() {
    local file_path=$1
    local filename=$(basename "$file_path")
    
    ((TOTAL++))
    
    local has_errors=0
    local has_warnings=0
    
    echo -e "${BLUE}📄 Validating: $filename${NC}"
    
    # Check 1: File is not empty
    if [ ! -s "$file_path" ]; then
        echo -e "${RED}   ❌ File is empty${NC}"
        ((has_errors++))
    fi
    
    # Check 2: Has frontmatter (starts with ---)
    if ! head -1 "$file_path" | grep -q "^---"; then
        echo -e "${YELLOW}   ⚠️  No frontmatter found${NC}"
        ((has_warnings++))
    else
        echo -e "${GREEN}   ✓ Has frontmatter${NC}"
        
        # Check for required frontmatter fields
        if ! grep -q "^name:" "$file_path"; then
            echo -e "${YELLOW}   ⚠️  Missing 'name' field${NC}"
            ((has_warnings++))
        fi
        
        if ! grep -q "^description:" "$file_path"; then
            echo -e "${YELLOW}   ⚠️  Missing 'description' field${NC}"
            ((has_warnings++))
        fi
        
        if ! grep -q "^tags:" "$file_path"; then
            echo -e "${YELLOW}   ⚠️  Missing 'tags' field${NC}"
            ((has_warnings++))
        fi
    fi
    
    # Check 3: File extension
    local ext="${filename##*.}"
    if [[ ! "$ext" =~ ^(md|mdown|txt)$ ]]; then
        echo -e "${YELLOW}   ⚠️  Unusual file extension: .$ext${NC}"
        ((has_warnings++))
    fi
    
    # Summary for this file
    if [ $has_errors -eq 0 ] && [ $has_warnings -eq 0 ]; then
        echo -e "${GREEN}   ✅ Valid${NC}"
        ((VALID++))
    elif [ $has_errors -eq 0 ]; then
        echo -e "${YELLOW}   ⚠️  ${has_warnings} warnings${NC}"
        ((WARNINGS++))
    else
        echo -e "${RED}   ❌ ${has_errors} errors, ${has_warnings} warnings${NC}"
        ((ERRORS++))
    fi
    
    echo ""
}

# Find and validate all rule files
if [ -n "$CATEGORY" ] && [ "$CATEGORY" != "--category" ]; then
    TARGET_DIR="$RULES_DIR/$CATEGORY"
    if [ ! -d "$TARGET_DIR" ]; then
        echo -e "${RED}Error: Category not found: $CATEGORY${NC}"
        exit 1
    fi
    echo "Validating category: $CATEGORY"
    echo ""
else
    TARGET_DIR="$RULES_DIR"
    echo "Validating all rules"
    echo ""
fi

find "$TARGET_DIR" -type f \( -name "*.md" -o -name "*.mdown" -o -name "*.txt" \) | while read -r rule_file; do
    validate_rule_file "$rule_file"
done

echo "======================================================================="
echo "VALIDATION SUMMARY"
echo "======================================================================="
echo "Total files checked: $TOTAL"
echo -e "${GREEN}✅ Valid: $VALID${NC}"
if [ $WARNINGS -gt 0 ]; then
    echo -e "${YELLOW}⚠️  With warnings: $WARNINGS${NC}"
fi
if [ $ERRORS -gt 0 ]; then
    echo -e "${RED}❌ With errors: $ERRORS${NC}"
fi
echo "======================================================================="

if [ $ERRORS -gt 0 ]; then
    exit 1
fi

