# Directory Structure

```text
/
├── CLAUDE.md                    # Master configuration
├── .claude/                     # Agent definitions, skills, hooks, rules, docs
│   ├── agents/                  # 15 agent definitions
│   ├── skills/                  # 25 slash commands
│   ├── hooks/                   # 8 hook scripts
│   ├── rules/                   # 6 path-scoped rules
│   └── docs/
│       ├── templates/           # 15 document templates
│       └── workflow-catalog.yaml
├── projects/                    # Project directories (gitignored)
│   └── {project-name}/
│       ├── script/              # Scripts
│       ├── characters/          # Character designs
│       ├── storyboard/          # Storyboards
│       ├── assets/              # Reference images
│       ├── output/              # Generated videos
│       └── metadata/            # Project metadata
├── archive/                     # Completed projects
├── scripts/                     # Utility scripts
└── docs/                        # Technical documentation
```
