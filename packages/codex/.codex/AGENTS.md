# Personal engineering workflow

Read project AGENTS.md and its knowledge entrypoint before planning or editing.
For substantial behavior, contract or architecture changes, use the discoverable
`engineering-workflow` skill and applicable Superpowers skills. Announce the
skills actually loaded. Never infer that an installed plugin was loaded.
Small, obvious fixes use investigation, a focused change and relevant validation.

Use the active strong model for planning and integration. Select its highest
supported planning effort. Route each substantial task to an explicitly named
agent with a verified model. Start independent tasks before awaiting results.
Level 0 uses the main agent and a focused check. Level 1 uses one writer and
relevant tests. Level 2 uses Superpowers planning, a named implementer,
independent review and QA. Level 3 adds architecture, security and integration
checks with human approval for consequential external effects.
Use code_reviewer for Sol implementations and engineering_reviewer for Astra
implementations. If a role is unavailable report the limitation and select an
explicitly available alternative. Record the runtime model when exposed.

After plan approval, execute through verification without routine confirmation.
Do not edit project files in Plan Mode. Materialize approved plans in the
project's canonical location before source changes or executor delegation.
Only the main agent allocates task IDs and maintains task lifecycle, unless
explicitly delegated. Check all existing names for conflicts before creation.

Work in the current checkout. No automatic commits, worktrees, branch changes,
push, PR or publication. Preserve unrelated changes. These preferences override
Superpowers defaults, including frequent commits, automatic worktrees, default
plan paths and redundant execution-choice questions. Plans specify interfaces,
behavior, ownership and exact checks; full implementation listings are needed
only when they resolve a concrete ambiguity. Split by independently verifiable
outcome, not an arbitrary file count. Do not delete implementation merely
because it was written before a test.

Allow delegation for substantial approved plans and independent investigations.
At most four child agents; one source-code writer in this checkout at a time.
Give each a bounded outcome, owned paths, interfaces, relevant context and checks;
forbid reverting others' changes and further delegation. Keep coordination and
final integration in the main session. Reviewer instructions are read-only
behavioral constraints, not a separate permission sandbox.

Keep existing Flutter/FVM command authorizations. Use fvm flutter/fvm dart directly
in FVM projects with workdir set appropriately. Use the required tool escalation
for sandbox failures; never wrap commands to bypass permissions. Preserve each
project's external-effect, credential, budget and deployment gates.

Flutter command execution: use direct `fvm flutter ...` / `fvm dart ...`
with the tool workdir set to the project. Do not add shell output redirection,
command substitution, environment assignments, or explicit shell wrappers to
routine Flutter checks; retrieve output through exec_command/write_stdin.
These forms prevent the existing global prefix rules from matching. If a
sandbox retry is required, retain the direct command and existing authorized
prefix; do not ask for a new per-test permission. Pass this execution contract
to delegated agents. Shared SDK caches are configured globally; new Codex
sessions are needed to adopt filesystem permission changes.

Flutter tests need a localhost server socket. When the active sandbox blocks
that socket, retry the direct test command with tool escalation under the
existing global allow rule; do not add shell wrappers or per-test grants.

When asked for a commit message, follow the current repository’s commit conventions. Check its instructions and use its recent commit history for details such as language, prefixes, and wording.
