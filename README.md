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
in a selected lane, or run `dev factory reuse --dry-run` there. Automatic reuse
requires explicit approval, a standalone automation profile and verified closeout.
Managed projects keep their own controller.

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
