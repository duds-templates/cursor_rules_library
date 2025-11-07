#!/bin/bash
# apply_rules.sh - Apply Cursor rules to target project(s)
# Usage: ./apply_rules.sh --project /path/to/project [--global|--stack <stack>|--tags <tags>|--auto]

set -e

LIBRARY_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )/.." && pwd )"
RULES_DIR="$LIBRARY_DIR/rules"

# Colours
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

# Parse arguments
PROJECT_PATH=""
MODE="auto"
STACK=""
TAGS=""

while [[ $# -gt 0 ]]; do
    case $1 in
        --project)
            PROJECT_PATH="$2"
            shift 2
            ;;
        --global)
            MODE="global"
            shift
            ;;
        --stack)
            MODE="stack"
            STACK="$2"
            shift 2
            ;;
        --tags)
            MODE="tags"
            TAGS="$2"
            shift 2
            ;;
        --auto)
            MODE="auto"
            shift
            ;;
        *)
            echo -e "${RED}Unknown option: $1${NC}"
            exit 1
            ;;
    esac
done

if [ -z "$PROJECT_PATH" ]; then
    echo -e "${RED}Error: --project is required${NC}"
    echo "Usage: $0 --project /path/to/project [--global|--stack <stack>|--tags <tags>|--auto]"
    exit 1
fi

if [ ! -d "$PROJECT_PATH" ]; then
    echo -e "${RED}Error: Project directory not found: $PROJECT_PATH${NC}"
    exit 1
fi

echo "======================================================================="
echo "CURSOR RULES APPLICATION"
echo "======================================================================="
echo ""
echo "Project: $(basename $PROJECT_PATH)"
echo "Mode: $MODE"
echo ""

# Create .cursor/rules directory if it doesn't exist
CURSOR_RULES_DIR="$PROJECT_PATH/.cursor/rules"
mkdir -p "$CURSOR_RULES_DIR"

COPIED=0

apply_rules_from_dir() {
    local source_dir=$1
    local category_name=$2
    
    if [ ! -d "$source_dir" ]; then
        return
    fi
    
    echo -e "${BLUE}📋 Applying rules from: $category_name${NC}"
    
    local target_dir="$CURSOR_RULES_DIR/$category_name"
    mkdir -p "$target_dir"
    
    # Copy all rule files
    find "$source_dir" -type f \( -name "*.md" -o -name "*.mdown" -o -name "*.txt" \) | while read -r rule_file; do
        local filename=$(basename "$rule_file")
        local target_file="$target_dir/$filename"
        
        if [ -f "$target_file" ]; then
            echo -e "${YELLOW}   ⏭️  Skipped (exists): $filename${NC}"
        else
            cp "$rule_file" "$target_file"
            echo -e "${GREEN}   ✅ Copied: $filename${NC}"
            ((COPIED++))
        fi
    done
}

case $MODE in
    global)
        apply_rules_from_dir "$RULES_DIR/global" "global"
        ;;
    
    stack)
        apply_rules_from_dir "$RULES_DIR/tech_stacks/$STACK" "tech_stacks/$STACK"
        ;;
    
    tags)
        echo -e "${YELLOW}⚠️  Tag-based application not yet implemented${NC}"
        echo "   This requires parsing frontmatter from all rules"
        ;;
    
    auto)
        echo -e "${BLUE}🔍 Auto-detecting project type...${NC}"
        
        # Apply global rules first
        apply_rules_from_dir "$RULES_DIR/global" "global"
        
        # Detect tech stack and apply appropriate rules
        if [ -f "$PROJECT_PATH/package.json" ]; then
            echo -e "${BLUE}   Detected: Node.js project${NC}"
            
            if grep -q "\"next\"" "$PROJECT_PATH/package.json"; then
                echo -e "${BLUE}   Detected: Next.js${NC}"
                apply_rules_from_dir "$RULES_DIR/tech_stacks/typescript_react" "tech_stacks/typescript_react"
            elif grep -q "\"react\"" "$PROJECT_PATH/package.json"; then
                echo -e "${BLUE}   Detected: React${NC}"
                apply_rules_from_dir "$RULES_DIR/tech_stacks/typescript_react" "tech_stacks/typescript_react"
            elif grep -q "\"astro\"" "$PROJECT_PATH/package.json"; then
                echo -e "${BLUE}   Detected: Astro${NC}"
                apply_rules_from_dir "$RULES_DIR/tech_stacks/astro" "tech_stacks/astro"
            fi
        fi
        
        if [ -f "$PROJECT_PATH/requirements.txt" ] || [ -f "$PROJECT_PATH/pyproject.toml" ]; then
            echo -e "${BLUE}   Detected: Python project${NC}"
            apply_rules_from_dir "$RULES_DIR/tech_stacks/python" "tech_stacks/python"
        fi
        
        # Apply specialised rules based on indicators
        if [ -f "$PROJECT_PATH/Dockerfile" ] || [ -f "$PROJECT_PATH/docker-compose.yml" ]; then
            apply_rules_from_dir "$RULES_DIR/specialised/deployment" "specialised/deployment"
        fi
        
        if [ -d "$PROJECT_PATH/tests" ] || [ -d "$PROJECT_PATH/__tests__" ]; then
            apply_rules_from_dir "$RULES_DIR/specialised/testing" "specialised/testing"
        fi
        
        if [ -d "$PROJECT_PATH/docs" ]; then
            apply_rules_from_dir "$RULES_DIR/specialised/documentation" "specialised/documentation"
        fi
        ;;
esac

echo ""
echo "======================================================================="
echo "SUMMARY"
echo "======================================================================="
echo -e "${GREEN}✅ Rules copied: $COPIED${NC}"
echo "📁 Target: $CURSOR_RULES_DIR"
echo "======================================================================="

