# KAS Project

Keyboard and agent-control experiments for software developers using Google Antigravity IDE.

## Current Prototype

The current prototype is an Antigravity-oriented AI keymap for Mac keyboards.

- Design spec: `docs/antigravity-ai-keymap-v0.1.md`
- Karabiner complex modification: `karabiner/antigravity-ai-layer.json`
- Optional Hammerspoon prompt macros: `hammerspoon/antigravity_ai_layer.lua`

## Install for Local Testing

### 1. Add the Karabiner complex modification

Copy or symlink the JSON file into Karabiner's complex modifications folder:

```sh
mkdir -p ~/.config/karabiner/assets/complex_modifications
ln -sf "$PWD/karabiner/antigravity-ai-layer.json" \
  ~/.config/karabiner/assets/complex_modifications/antigravity-ai-layer.json
```

Then open Karabiner-Elements:

```text
Complex Modifications -> Add rule -> Antigravity IDE AI Layer v0.1
```

### 2. Optional: load Hammerspoon prompt macros

Add this to `~/.hammerspoon/init.lua`:

```lua
dofile("/Users/ogatamakoto/Documents/KAS-project/hammerspoon/antigravity_ai_layer.lua")
```

Then reload Hammerspoon config.

## MVP Keys

```text
Caps tap       -> Esc
Caps hold + M  -> Cmd + E, toggle Antigravity Editor / Agent Manager
Caps hold + ;  -> Cmd + ,, open Antigravity settings
Caps hold + Y  -> Hyper + Y, plan prompt
Caps hold + R  -> Hyper + R, review prompt
Caps hold + F  -> Hyper + F, fix prompt
Caps hold + T  -> Hyper + T, test prompt
Caps hold + D  -> Hyper + D, diff prompt
Caps hold + A  -> Hyper + A, add context prompt
Caps hold + X  -> Esc
Caps hold + Enter  -> Hyper + Enter, approve prompt
Caps hold + Delete -> Hyper + Delete, request changes prompt
Caps hold + Space  -> Hyper + Space, continue prompt
```

`Hyper` means `Command + Control + Option + Shift`.
