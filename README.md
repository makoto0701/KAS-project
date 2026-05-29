# KAS Project

KAS Project is an experiment in designing a keyboard experience for developers who work with AI agents for long stretches of time.

Modern AI coding tools are starting to behave less like autocomplete and more like collaborators: they plan, edit files, run commands, produce artifacts, ask for approval, and sometimes need to be stopped or redirected. This project explores what a keyboard should look like when the primary interaction is not only typing code, but steering agents.

The first target is Google Antigravity IDE on macOS.

## Project Goal

The long-term goal is to design a developer-focused keyboard or keyboard layer that makes AI agent operation faster, safer, and less mentally noisy.

The project is currently focused on three questions:

- What agent actions deserve dedicated keys?
- Which actions should be fast, and which should be deliberately harder to trigger?
- Can we prototype the interaction model with existing tools before designing custom hardware?

This is not intended to be a generic macro pack. The core idea is to treat AI agent control as a first-class input mode, alongside normal typing and editor navigation.

## Current Status

This repository currently contains a v0.1 software prototype:

- A Mac keyboard AI layer for Antigravity IDE
- A Karabiner-Elements complex modification
- Optional Hammerspoon prompt macros
- A design document describing the keymap and open questions

The prototype uses `Caps Lock` as an AI layer key:

```text
Caps Lock tap       -> Esc
Caps Lock hold      -> AI Layer
Caps Lock + key     -> AI command
```

For commands that are not direct Antigravity shortcuts, Karabiner emits `Hyper + key`.

```text
Hyper = Command + Control + Option + Shift
```

A separate macro runner, such as Hammerspoon, Keyboard Maestro, Raycast, or Shortcuts, can then translate those `Hyper` shortcuts into prompt insertion or app-specific actions.

## Why Antigravity IDE

Antigravity is an agent-first development environment, which makes it a useful starting point for this project.

The keymap is designed around agent workflows such as:

- opening the Agent Manager
- creating an implementation plan
- adding context
- reviewing artifacts and diffs
- fixing errors or failing tests
- running verification
- approving or requesting changes
- stopping or cancelling agent work

This makes Antigravity a better early target than a conventional editor-only workflow.

## Repository Structure

```text
README.md
docs/
  antigravity-ai-keymap-v0.1.md
karabiner/
  antigravity-ai-layer.json
hammerspoon/
  antigravity_ai_layer.lua
```

## MVP Keymap

```text
Caps tap             -> Esc
Caps hold + M        -> Cmd + E, toggle Antigravity Editor / Agent Manager
Caps hold + ;        -> Cmd + ,, open Antigravity settings
Caps hold + Y        -> Hyper + Y, plan prompt
Caps hold + R        -> Hyper + R, review prompt
Caps hold + F        -> Hyper + F, fix prompt
Caps hold + T        -> Hyper + T, test prompt
Caps hold + D        -> Hyper + D, diff prompt
Caps hold + A        -> Hyper + A, add context prompt
Caps hold + X        -> Esc, stop/cancel current UI action
Caps hold + Enter    -> Hyper + Enter, approve prompt
Caps hold + Delete   -> Hyper + Delete, request changes prompt
Caps hold + Space    -> Hyper + Space, continue prompt
```

The detailed design is in [`docs/antigravity-ai-keymap-v0.1.md`](docs/antigravity-ai-keymap-v0.1.md).

## Local Testing

Install Karabiner-Elements, then link the complex modification:

```sh
mkdir -p ~/.config/karabiner/assets/complex_modifications
ln -sf "$PWD/karabiner/antigravity-ai-layer.json" \
  ~/.config/karabiner/assets/complex_modifications/antigravity-ai-layer.json
```

Open Karabiner-Elements and enable:

```text
Complex Modifications -> Add rule -> Antigravity IDE AI Layer v0.1
```

For prompt insertion, install Hammerspoon and add this to `~/.hammerspoon/init.lua`:

```lua
dofile("/path/to/KAS-project/hammerspoon/antigravity_ai_layer.lua")
```

Then reload Hammerspoon.

## Design Principles

- Keep normal typing untouched.
- Put agent controls behind a deliberate layer.
- Make stop/cancel easy to reach.
- Make approval and rejection explicit.
- Separate keyboard firmware from app-specific prompt behavior.
- Prototype with software before committing to custom hardware.

## What Comes Next

Near-term work:

- Test the v0.1 keymap in real Antigravity sessions
- Measure accidental triggers and frequently used commands
- Improve prompt macros based on actual developer workflows
- Decide whether `Stop`, `Approve`, and `Request Changes` need more deliberate physical gestures
- Add support for other macro runners

Longer-term work:

- Explore a dedicated AI-agent macropad
- Add physical controls for autonomy, verbosity, and context scope
- Design a hardware layout for developers who use agentic IDEs daily
- Compare Antigravity-specific mappings with mappings for other AI coding environments

## Project Stage

This is an early prototype. The repository is useful for discussion, testing, and iteration, but it is not a finished product.

Feedback is especially useful from developers who use AI agents as part of their daily coding workflow.
