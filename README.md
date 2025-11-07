# Cursor Rules Library

**Last Updated:** 07/11/2025

A centralised, tagged library of Cursor AI rules and commands organised by technology stack and purpose.

## 📊 Overview

- **Total Rules:** 84 files across 7 projects
- **Total Commands:** 34 files across 7 projects
- **Organisation:** By technology stack, global scope, and specialised purposes

## 📁 Directory Structure

```
cursor_rules_library/
├── README.md                    # This file
├── rules/
│   ├── global/                  # Universal rules for all projects
│   ├── tech_stacks/
│   │   ├── typescript_react/   # React/Next.js/TypeScript projects
│   │   ├── python/              # Python projects
│   │   ├── astro/               # Astro projects
│   │   └── general_web/         # General web development
│   ├── specialised/
│   │   ├── testing/             # Testing-focused rules
│   │   ├── documentation/       # Documentation rules
│   │   └── deployment/          # Deployment and CI/CD rules
│   └── project_specific/        # Unique project rules
├── commands/
│   ├── global/
│   ├── tech_stacks/
│   └── specialised/
├── .rules-registry.json         # Metadata for all rules
└── scripts/
    ├── apply_rules.sh           # Apply rules to target project(s)
    ├── sync_rules.sh            # Sync rules from all projects
    └── validate_rules.sh        # Validate rule syntax and structure
```

## 🏷️ Tagging System

Each rule/command file includes frontmatter metadata for organisation:

```yaml
---
name: "TypeScript Strict Mode"
description: "Enforces strict TypeScript configuration"
tags: ["typescript", "code-quality", "type-safety"]
applies_to:
  - "tech_stack:typescript"
  - "tech_stack:react"
  - "tech_stack:nextjs"
scope: "tech_stack"  # global | tech_stack | project_specific
compatibility: ["cursor >= 0.40"]
author: "Dale Rogers"
created: "2025-11-07"
updated: "2025-11-07"
---

# Rule content starts here
```

## 📖 Current Inventory

### Projects with Cursor Files

1. **portfolio_v3** - 4 rules, 27 commands
2. **dale_rogers_portfolio** - 24 rules, 0 commands
3. **aegrid** - 15 rules, 1 command
4. **procedural_design_scratch** - 4 rules, 6 commands
5. **my_nab** - 6 rules, 0 commands
6. **capopt_platform** - 12 rules, 0 commands
7. **portfolio** - 19 rules, 0 commands

### Scope Distribution

- **Global Rules:** Universal best practices applicable to all projects
- **Tech Stack Rules:** Technology-specific guidelines (TypeScript, React, Python, etc.)
- **Specialised Rules:** Purpose-specific rules (testing, documentation, deployment)
- **Project-Specific:** Unique rules for particular projects

## 🚀 Usage

### Apply Rules to a Project

```bash
# Apply all global rules
./scripts/apply_rules.sh --global --project /path/to/project

# Apply TypeScript stack rules
./scripts/apply_rules.sh --stack typescript --project /path/to/project

# Apply specific tagged rules
./scripts/apply_rules.sh --tags testing,ci-cd --project /path/to/project

# Apply all relevant rules based on project detection
./scripts/apply_rules.sh --auto --project /path/to/project
```

### Sync Rules from Projects

```bash
# Sync rules from all projects
./scripts/sync_rules.sh --all

# Sync from specific project
./scripts/sync_rules.sh --project /path/to/project
```

### Validate Rules

```bash
# Validate all rules
./scripts/validate_rules.sh

# Validate specific category
./scripts/validate_rules.sh --category tech_stacks/typescript_react
```

## 📋 Registry Schema

The `.rules-registry.json` file contains metadata for all rules:

```json
{
  "rules": [
    {
      "id": "typescript-strict-mode",
      "path": "rules/tech_stacks/typescript_react/strict-mode.md",
      "name": "TypeScript Strict Mode",
      "tags": ["typescript", "code-quality"],
      "applies_to": ["typescript", "react", "nextjs"],
      "scope": "tech_stack",
      "usage_count": 5,
      "projects_using": ["aegrid", "dale_rogers_portfolio"]
    }
  ],
  "commands": [...]
}
```

## 🔄 Migration Strategy

### For Existing Projects

1. **Backup:** Copy current `.cursor` directory
2. **Review:** Check rules against library
3. **Apply:** Use `apply_rules.sh` to add library rules
4. **Test:** Verify Cursor behaviour
5. **Clean:** Remove duplicates from project

### For New Projects

1. **Detect:** Identify tech stack
2. **Apply:** Run `apply_rules.sh --auto`
3. **Customise:** Add project-specific rules as needed

## 🛠️ Management

### Adding New Rules

1. Create rule file with proper frontmatter
2. Place in appropriate directory
3. Run `validate_rules.sh`
4. Update registry: `sync_rules.sh`

### Updating Existing Rules

1. Edit rule file
2. Update `updated` field in frontmatter
3. Run `sync_rules.sh` to refresh registry

### Deprecating Rules

1. Add `deprecated: true` to frontmatter
2. Add `deprecated_reason` and `replacement`
3. Update registry

## 📊 Best Practices

### Rule Design

- **Specific:** Clear, actionable guidance
- **Contextual:** Include when/why to apply
- **Examples:** Show good and bad patterns
- **Versioned:** Track changes over time

### Organisation

- **DRY Principle:** Avoid duplicating rules
- **Single Responsibility:** One purpose per rule
- **Clear Naming:** Descriptive file names
- **Proper Tagging:** Enable discovery

### Documentation

- **Frontmatter:** Always include metadata
- **Purpose:** Explain why the rule exists
- **Usage:** Show how to apply it
- **References:** Link to docs/standards

## 🔗 Related Documentation

- **Project Registry:** `../.project-registry.json`
- **Cursor Inventory:** `../cursor_files_inventory.json`
- **Tech Stacks Guide:** `../TECH_STACKS.md`

## 🤝 Contributing

When adding new rules:

1. Follow the frontmatter schema
2. Use clear, descriptive names
3. Tag appropriately
4. Document usage and examples
5. Test with Cursor before committing

---

*Generated by project organisation system - 07/11/2025*

