# Homebrew Tap

Homebrew formulas for tools by [Jeryl Estopace](https://github.com/jeryldev).

## Installation

```zsh
brew tap jeryldev/tap
```

## Available Formulas

### dev-session-manager

Manage tmux sessions, Git worktrees and agent workflows from the terminal.

```zsh
brew install jeryldev/tap/dev-session-manager
```

Or after tapping:

```zsh
brew install dev-session-manager
```

Run `dev help` for commands and shortcuts. For optional project setup, run
`dev factory onboard --preview` inside a Git checkout. Review the proposed checks
and tools with `dev factory onboard` before saving. The [factory guide](https://github.com/jeryldev/dev-session-manager/blob/main/docs/factory.md#one-time-project-setup)
covers one-time approval, manual checks and supervised execution.

To preview the optional [delivery contract](https://github.com/jeryldev/dev-session-manager/blob/main/docs/factory.md#delivery-contract)
for a new project, run `dev factory onboard --contract --preview`. Existing
profiles stay unchanged when you upgrade.

Use `dev factory lanes` to inspect worktrees, including those without an open
tmux tab. To [follow a pull request](https://github.com/jeryldev/dev-session-manager/blob/main/docs/factory.md#follow-a-pull-request),
run `dev factory follow 42 --refresh` with your PR number. Use
`dev factory retro --merges` to review outstanding QA and retrospectives.

Press **prefix + F**, then **u** to [preview worktree reuse](https://github.com/jeryldev/dev-session-manager/blob/main/docs/factory.md#reuse-a-dedicated-lane)
in a selected lane, or run `dev factory reuse --dry-run` there. In an approved
standalone lane, use `--reset` for the next independent goal, `--stack GOAL`
for dependent work, `--resume TASK` to return to an existing task, or `--park`
to leave the worktree idle. Use `dev factory reuse --help` for all options.
Automatic dispatch requires a standalone automation profile. Managed projects
keep their existing controller and queue.

Use `dev factory managed` for a local preview of Agent Grid external
worktrees. In the Allocator One primary checkout, `dev factory managed --observe`
reads GitHub, Harness and enforced RCL status once. Add `--ledger FILE` to
[check the last closeout](https://github.com/jeryldev/dev-session-manager/blob/main/docs/factory.md#observe-allocator-one).
Observation requires authenticated `gh` and `infraone` CLIs and works without
the bridge or handoff approval.

Homebrew includes the optional Allocator One bridge at
`$(brew --prefix jeryldev/tap/dev-session-manager)/libexec/dsm-allocator-one`.
Installing it leaves managed automation disabled. Review the
[controller setup and recovery guide](https://github.com/jeryldev/dev-session-manager/blob/main/docs/factory.md#automatic-agent-grid-handoffs)
before approving a pool or configuring database preparation.

**Repository:** [jeryldev/dev-session-manager](https://github.com/jeryldev/dev-session-manager)

### kb

Terminal Kanban board for personal project management.

```zsh
brew install jeryldev/tap/kb
```

Or after tapping:

```zsh
brew install kb
```

**Repository:** [jeryldev/kb](https://github.com/jeryldev/kb)

## License

MIT
