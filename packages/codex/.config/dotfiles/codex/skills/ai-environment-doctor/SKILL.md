---
name: ai-environment-doctor
description: Diagnose Codex configuration loading, agent routing, skill discovery and project MCP operations with runtime evidence.
---

# ai-environment-doctor

Run codex --version and validate the trusted project's effective configuration with codex app-server --strict-config --print-startup-config. Inspect only redacted fields. Compare agent TOML names, explicit model IDs and efforts against the current account catalog. Check the actual fresh-session skill catalog and detect duplicate skill sources. For Superpowers verify one active source and record loaded workflows.

For delegation diagnostics launch two independent named read-only tasks on distinct configured models before waiting. Record native thread IDs, model, effort, timestamps, status, summaries and overlapping intervals. If unavailable mark each missing field unverified. For MCP, distinguish configuration, initialize/tools-list and a successful scoped tool call. For Dart compare the project SDK pin with direct FVM versions and the running server's SDK; exercise analysis and one existing test in the requested workspace. Runtime inspection requires an available test app.

Report passed, failed and unverified checks, baseline differences and specific recovery actions. Avoid exporting raw logs, prompts, credentials or private source. Apply repairs only when requested.
