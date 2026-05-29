# Antigravity IDE AI Keymap v0.1

## Purpose

This keymap is designed for software developers using Google Antigravity IDE on a Mac keyboard.

The goal is not to make prompt typing shorter. The goal is to make agent operation faster:

- start and steer plans
- add context
- inspect artifacts and diffs
- approve or reject agent work
- stop runaway work quickly
- switch between the editor and Agent Manager

## Target Environment

- OS: macOS
- Keyboard assumption: Mac layout
- First implementation: Karabiner-Elements complex modification
- Optional macro runner: Keyboard Maestro, Raycast, Hammerspoon, or Shortcuts
- Target app: Antigravity IDE

## Layer Model

Use Caps Lock as an AI chord key.

```text
Caps Lock tap       -> Esc
Caps Lock + key     -> AI command chord
```

For the current prototype, most AI chords emit `Hyper + key`.

```text
Hyper = Command + Control + Option + Shift
```

This keeps the keyboard mapping stable while allowing the actual Antigravity behavior to be changed in a Mac-side macro tool.

## Primary Keymap

```text
AI Chords

Caps + Q: Ask selection/current file
Caps + W: Explain why/design intent
Caps + E: Implement current task
Caps + R: Review artifact/diff
Caps + T: Test relevant behavior
Caps + Y: Plan before editing
Caps + U: Undo/revert AI change
Caps + I: Show task info/status
Caps + O: Open current artifact
Caps + P: Permissions/settings related action

Caps + A: Add context
Caps + S: Search codebase
Caps + D: Show/summarize diff
Caps + F: Fix current issue
Caps + G: Generate boilerplate/tests/docs
Caps + H: Hold/pause agent
Caps + J: Previous artifact/item
Caps + K: Next artifact/item
Caps + L: Logs/terminal output
Caps + ;: Open Antigravity settings

Caps + Z: Back/revert navigation
Caps + X: Stop/cancel agent
Caps + C: Copy selection as context
Caps + V: Prompt template
Caps + B: Build/verify
Caps + N: New agent/task
Caps + M: Toggle Agent Manager
Caps + ,: Less detail/autonomy
Caps + .: More detail/autonomy
Caps + /: Help/command reference

Caps + Space: Send/continue
Caps + Enter: Approve
Caps + Delete: Reject/request changes
Caps + Esc: Cancel/close
Caps + Tab: Switch focus
```

## MVP Bindings

These are the first bindings to test.

| Key | Output | Intended behavior |
| --- | --- | --- |
| `Caps + M` | `Cmd + E` | Toggle Editor / Agent Manager |
| `Caps + ;` | `Cmd + ,` | Open Antigravity settings |
| `Caps + Y` | `Hyper + Y` | Create implementation plan |
| `Caps + R` | `Hyper + R` | Review current artifact or diff |
| `Caps + F` | `Hyper + F` | Fix current error or failing test |
| `Caps + T` | `Hyper + T` | Run relevant tests / add missing tests |
| `Caps + D` | `Hyper + D` | Show and summarize current diff |
| `Caps + A` | `Hyper + A` | Add context |
| `Caps + X` | `Esc` | Stop/cancel current UI action |
| `Caps + Enter` | `Hyper + Enter` | Approve artifact/plan/change |
| `Caps + Delete` | `Hyper + Delete` | Reject or request changes |
| `Caps + Space` | `Hyper + Space` | Send/continue |

## Suggested Prompt Macros

Bind these in Keyboard Maestro, Raycast, Hammerspoon, or another macro runner.

This repository includes a Hammerspoon sample:

```text
hammerspoon/antigravity_ai_layer.lua
```

The sample maps the `Hyper + key` outputs from Karabiner to prompt insertion.

### `Hyper + Y` Plan

```text
Create an implementation plan before editing files. Identify the files you expect to touch, the tests or checks you will run, and any risks or assumptions.
```

### `Hyper + R` Review

```text
Review the current artifact or diff for bugs, regressions, missing tests, maintainability issues, and risky assumptions. Lead with concrete findings.
```

### `Hyper + F` Fix

```text
Fix the current error, failing test, or diagnostic. Explain the root cause briefly, then make the smallest safe change and verify it.
```

### `Hyper + T` Test

```text
Run the relevant tests. If coverage is missing for the changed behavior, add focused tests first, then run them.
```

### `Hyper + D` Diff

```text
Show the current diff and summarize the behavioral changes, risk areas, and recommended next verification step.
```

### `Hyper + A` Add Context

```text
Use the current selection, active file, terminal output, and related files as context for the next step. Ask only if a necessary piece of context is missing.
```

### `Hyper + Delete` Request Changes

```text
Request changes. Explain what should be changed, why, and what acceptance criteria must be met before approval.
```

## Evaluation Criteria

Track these during the first week of use:

- commands used per day
- accidental triggers
- time from seeing an artifact to approving or requesting changes
- time from test failure to fix request
- number of times `Stop` is needed
- keys that feel hard to reach
- commands that are missing

## Open Design Questions

- Should `Caps + X` map to `Esc`, a dedicated Antigravity stop shortcut, or a macro?
- Should approval keys be reachable by one hand, or intentionally require a more deliberate chord?
- Should `Plan` and `Implement` be separate keys, or a single key with a mode toggle?
- Should context keys be split into file, selection, terminal, and git diff?
- Should the final hardware include a physical dial for autonomy/detail level?
