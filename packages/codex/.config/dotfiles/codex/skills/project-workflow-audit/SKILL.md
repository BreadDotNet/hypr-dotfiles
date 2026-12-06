---
name: project-workflow-audit
description: Inspect a repository's existing agent workflow, architecture and verification commands before initialization or migration.
---

# project-workflow-audit

Identify Git root, branch, dirty paths and sanitized remote. Examine root and scoped AGENTS.md, overrides, existing knowledge entrypoints, plans, skills, agent TOMLs, MCP definitions and ignored local config. Read only the metadata needed to establish scope; keep credential values private.

Trace languages, frameworks, SDK pins, module boundaries, package manager, CI jobs, tests, release gates and actual executable entrypoints. Compare instructions with code and CI. For monorepos record working directories and component-specific commands. Identify duplicate names, inherited models, conflicting guidance and unsupported config. Return an evidence table with paths, reusable assets, missing capabilities and checks safe to run. Keep the audit read-only.
