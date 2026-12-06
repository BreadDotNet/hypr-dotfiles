---
name: project-bootstrap
description: Initialize or update an AI development workflow in a new or existing project, including project instructions, native agents, official skills and MCP.
---

# project-bootstrap

Resolve the Git root with git rev-parse --show-toplevel. For a new directory without Git use the requested directory and ask for the intended stack only when no evidence identifies it. Read project-workflow-audit and complete its inventory first.

Use manifests and lockfiles to select commands. Inspect pubspec and FVM pins for Dart/Flutter, workspace scripts for JS/TS, React, Next.js and NestJS, go.mod for Go, Cargo workspace manifests for Rust, pyproject and lockfiles for Python, Gradle wrappers for Android, Xcode or Swift manifests for iOS, and project.godot for Godot. Identify desktop targets from their runner and packaging files. In mixed repositories map each component to its own working directory. For unfamiliar tooling consult its official documentation for the installed version.

Merge concise repository-specific guidance into AGENTS.md. Link the existing architecture entrypoint, test commands, scoped rules, external-effect gates and plan location. Add project-scoped .codex/agents/<role>.toml only for ongoing specialized work. Give each a unique name, description, developer_instructions, explicit verified model and supported reasoning effort. Use the global role catalog for general work. Preserve personal overrides and local config. Mark generated sections by stable headings and compare content before writing. Back up files privately before modification and preserve user edits on conflict.

Inspect supported official plugin and package skills. For Flutter verify the official dart-flutter marketplace plugin, project SDK, effective rules and a single functioning Dart MCP. Verify external providers only with consent. Run ai-environment-doctor, report created/preserved paths and repeat discovery: identical inputs must require zero further edits.
