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

Use Caps Lock as an AI layer key.

```text
Caps Lock tap       -> Esc
Caps Lock hold      -> AI Layer
Caps Lock + key     -> AI command
```

For the first prototype, most AI commands emit `Hyper + key`.

```text
Hyper = Command + Control + Option + Shift
```

This keeps the keyboard mapping stable while allowing the actual Antigravity behavior to be changed in a Mac-side macro tool.

## Primary Keymap

```text
AI Layer

Q: Ask selection/current file
W: Explain why/design intent
E: Implement current task
R: Review artifact/diff
T: Test relevant behavior
Y: Plan before editing
U: Undo/revert AI change
I: Show task info/status
O: Open current artifact
P: Permissions/settings related action

A: Add context
S: Search codebase
D: Show/summarize diff
F: Fix current issue
G: Generate boilerplate/tests/docs
H: Hold/pause agent
J: Previous artifact/item
K: Next artifact/item
L: Logs/terminal output
;: Open Antigravity settings

Z: Back/revert navigation
X: Stop/cancel agent
C: Copy selection as context
V: Prompt template
B: Build/verify
N: New agent/task
M: Toggle Agent Manager
,: Less detail/autonomy
.: More detail/autonomy
/: Help/command reference

Space: Send/continue
Enter: Approve
Delete: Reject/request changes
Esc: Cancel/close
Tab: Switch focus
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
