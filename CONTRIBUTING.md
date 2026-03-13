# Contributing

## Skill authoring rules
- Every skill must include `SKILL.md` with YAML frontmatter.
- Required frontmatter fields: `name`, `description`.
- Keep `description` explicit about when to trigger and when not to trigger.
- Keep references modular under `references/`.
- Do not copy third-party skill text verbatim.

## Naming rules
- Use kebab-case skill names.
- Skill folder name must match frontmatter `name`.
- Keep names stable to avoid breaking user prompts.

## Review checklist
- Frontmatter valid and parseable.
- No duplicate skill names across repository.
- Clear scope boundaries to avoid overlap.
- References links resolve.
- Example outputs are practical and testable.
