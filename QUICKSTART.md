# Quickstart

## 1. Development mode
- Edit skill content in `skills/`.
- Run `scripts/sync-skills.ps1` to mirror changes into `.agents/skills`.
- Restart agent session to pick up changes.

## 2. Validate skill pack
- Run `scripts/validate-skills.ps1`.
- Fix missing frontmatter fields, duplicate names, broken markdown links, and trigger-overlap warnings.

## 2.1 Prompt activation testing
- Use `docs/skill-prompt-test-matrix.md` to test positive/negative activation cases.
- Run tests in fresh sessions and record pass/fail for each skill.

## 3. Smoke prompts
Use focused prompts to verify activation boundaries:
- "Design high-level architecture for event-driven checkout system"
- "Design relational schema for order and payment domains"
- "Optimize this SQL query using EXPLAIN ANALYZE"
- "Implement Java 21 service layer with transaction boundaries"
- "Build Spring Boot 3 REST endpoint with validation and security"
- "Review this Spring + SQL code for security issues"
