# Local Skill Development

## Recommended workflow
1. Edit canonical files in `skills/`.
2. Run `scripts/sync-skills.ps1`.
3. Restart current agent session.
4. Run prompt smoke tests.

## Why two directories
- `skills/` supports portability across agents.
- `.agents/skills/` is Codex-native discovery path.

## No hot reload note
Most agent runtimes load skills at session start. Restart is typically required.
