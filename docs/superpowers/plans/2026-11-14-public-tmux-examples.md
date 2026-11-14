# Public tmux examples

Approved implementation plan, 2026-11-14.

- [x] Keep only neutral examples and instructions in the public tmux package; remove it from common selection.
- [x] Preserve active config and launcher locally, remove them from the index, ignore working configs/plugins/launchers. Move private tdev to ignored local shell overlay.
- [x] Replace personal README sections, audit entry and tests with generic documentation and isolated integration tests.
- [x] Verify examples, manual installation, conflicts/backups, repeat install/restow/uninstall, smoke, reload fixtures, syntax and Git privacy.

Owner: implementation agent; main agent integrates and independently reviews. No commits, history rewriting, plugin downloads or desktop reloads.

Ruling: load repository local shell overlay only when HOME local overlay is absent, preserving current local behavior without writing outside the checkout.

Verification: examples test (escalated isolated socket), smoke, theme-reload, codex-workflow, sh/zsh syntax, diff whitespace and Git ignore/privacy checks passed. shellcheck/shfmt absent; real macOS untested. Independent review belongs to main agent.
