# VN Agent Skills Pack

Cross-agent skill pack for system design, database design, SQL, Java 21, and Spring Boot 3.

## Goals
- Build reusable skills for Codex and other agent ecosystems.
- Keep skill boundaries clear to improve implicit activation accuracy.
- Use structure-driven authoring inspired by mature open-source skill packs.
- Keep content original (no direct copy from source repositories).

## Repository Layout
```text
.agents/skills/            # Codex-native discovery path
skills/                    # Canonical source path for cross-agent packaging
docs/                      # Guides and standards
scripts/                   # Sync and validation scripts
assets/templates/          # Shared output templates
agents/openai.yaml         # Optional UI metadata for Codex app
```

## Skill Set (v0.1.0 bootstrap)
- architecture-designer
- database-designer
- sql-pro
- java-architect
- spring-boot-engineer
- security-reviewer-java

## Source of Patterns
This project uses only structure and process inspiration from public skill frameworks.
All text content in this repository is re-authored.

## Install (Codex local)
1. Open this repository as workspace.
2. Ensure skill folders exist under `.agents/skills`.
3. Restart Codex session after updates.

## Install (Cross-agent)
Use `skills/` as canonical source and package/import based on your target agent tooling.

## Status
Bootstrap implementation in progress.
