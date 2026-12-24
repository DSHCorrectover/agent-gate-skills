# agent-gate-skills

An agentic skills pack with one idea at its core: **your coding agent must pass a gate before it is allowed to claim success.**

Free, open (MIT). Works with Claude Code, Cursor, Codex, and any harness that reads `SKILL.md`-style instruction files.

## The difference

Most skills teach your agent *how to work* (plan, execute, debug). Those exist and are great. This pack adds the missing layer on top: **gates that make claims verifiable before they leave the agent** — completion claims, bug-fix claims, external posts, bug reports. Each skill encodes hard rules from thousands of hours of adversarial verification work (security disclosures, standards contributions, cross-implementation replay testing).

## Skills

| Skill | Gate it enforces |
|---|---|
| `verification-gate` | No completion claim without fresh evidence in the current message; every factual claim gets a self-refutation pass; FAIL = no release |
| `systematic-debugging-gate` | Four-phase root-cause investigation before any fix; one failure → full-boundary probe, never layer-by-layer blind retries |
| `browser-dom-semantics` | DOM semantic layer only; pixel clicks reserved for native dialogs; escalate after 2 unresponsive rounds |
| `github-issue-discipline` | Attribution verification, assertion-grade triage, read-back reconciliation after posting |

## Install

Clone and point your harness at the `skills/` directory:

```bash
git clone https://github.com/DSHCorrectover/agent-gate-skills.git
# Claude Code: copy skills/<name> into ~/.claude/skills/
# Cursor / others: add skills/<name>/SKILL.md to your rules/skills path
```

## Commercial Services

If you're running agents in production and need independent verification of their claims — security audits of agent/MCP integrations, replayable evidence dossiers, conformance testing — contact **wangguigui@correctover.com**. Independent, court-ready, re-verifiable by any third party.

## License

MIT. Attribution notes inside each skill where methodology builds on obra/superpowers (MIT).
