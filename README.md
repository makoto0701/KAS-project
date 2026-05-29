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

---

# KAS Project 日本語版

KAS Project は、AIエージェントを長時間使いながら開発するソフトウェア開発者のために、キーボード体験を再設計する実験プロジェクトです。

近年のAIコーディングツールは、単なる補完機能ではなく、計画を立て、ファイルを編集し、コマンドを実行し、成果物を提示し、承認を求め、ときには停止や軌道修正を必要とする存在になりつつあります。このプロジェクトでは、主な操作が「コードを入力すること」だけでなく「エージェントを操縦すること」になったとき、キーボードはどうあるべきかを探ります。

最初の対象は、macOS 上の Google Antigravity IDE です。

## プロジェクトの目的

長期的な目標は、AIエージェントの操作をより速く、安全に、そして認知負荷を少なく行える、開発者向けのキーボードまたはキーボードレイヤーを設計することです。

現在は、次の3つの問いを中心に検討しています。

- どのエージェント操作に専用キーを割り当てるべきか
- どの操作は素早く実行できるべきで、どの操作はあえて慎重に実行させるべきか
- 専用ハードウェアを設計する前に、既存ツールで操作モデルを検証できるか

これは汎用的なマクロ集を作るプロジェクトではありません。通常の入力やエディタ操作と並ぶ、第一級の入力モードとして「AIエージェント操作」を扱うことが中心的なアイデアです。

## 現在の状況

このリポジトリには、現時点で v0.1 のソフトウェアプロトタイプが含まれています。

- Antigravity IDE 向けの Mac キーボード AI レイヤー
- Karabiner-Elements の complex modification
- 任意で使える Hammerspoon プロンプトマクロ
- キーマップと未解決の設計課題をまとめた設計ドキュメント

プロトタイプでは、`Caps Lock` を AI レイヤーキーとして使います。

```text
Caps Lock tap       -> Esc
Caps Lock hold      -> AI Layer
Caps Lock + key     -> AI command
```

Antigravity の直接ショートカットではないコマンドについては、Karabiner が `Hyper + key` を送信します。

```text
Hyper = Command + Control + Option + Shift
```

Hammerspoon、Keyboard Maestro、Raycast、Shortcuts などの別のマクロランナーを使うことで、これらの `Hyper` ショートカットをプロンプト挿入やアプリ固有の操作に変換できます。

## なぜ Antigravity IDE か

Antigravity は agent-first な開発環境であり、このプロジェクトの最初の検証対象として適しています。

このキーマップは、次のようなエージェント中心のワークフローを前提に設計しています。

- Agent Manager を開く
- 実装計画を作成する
- コンテキストを追加する
- artifact や diff をレビューする
- エラーや失敗したテストを修正する
- 検証を実行する
- 承認または修正依頼を行う
- エージェントの作業を停止またはキャンセルする

そのため、従来型のエディタ操作だけを前提にした環境よりも、Antigravity は初期検証に向いています。

## リポジトリ構成

```text
README.md
docs/
  antigravity-ai-keymap-v0.1.md
karabiner/
  antigravity-ai-layer.json
hammerspoon/
  antigravity_ai_layer.lua
```

## MVP キーマップ

```text
Caps tap             -> Esc
Caps hold + M        -> Cmd + E, Antigravity の Editor / Agent Manager を切り替え
Caps hold + ;        -> Cmd + ,, Antigravity 設定を開く
Caps hold + Y        -> Hyper + Y, 計画作成プロンプト
Caps hold + R        -> Hyper + R, レビュープロンプト
Caps hold + F        -> Hyper + F, 修正プロンプト
Caps hold + T        -> Hyper + T, テストプロンプト
Caps hold + D        -> Hyper + D, diff 確認プロンプト
Caps hold + A        -> Hyper + A, コンテキスト追加プロンプト
Caps hold + X        -> Esc, 現在のUI操作を停止/キャンセル
Caps hold + Enter    -> Hyper + Enter, 承認プロンプト
Caps hold + Delete   -> Hyper + Delete, 修正依頼プロンプト
Caps hold + Space    -> Hyper + Space, 続行プロンプト
```

詳細な設計は [`docs/antigravity-ai-keymap-v0.1.md`](docs/antigravity-ai-keymap-v0.1.md) にあります。

## ローカルでのテスト

Karabiner-Elements をインストールし、complex modification をリンクします。

```sh
mkdir -p ~/.config/karabiner/assets/complex_modifications
ln -sf "$PWD/karabiner/antigravity-ai-layer.json" \
  ~/.config/karabiner/assets/complex_modifications/antigravity-ai-layer.json
```

Karabiner-Elements を開き、次の rule を有効化します。

```text
Complex Modifications -> Add rule -> Antigravity IDE AI Layer v0.1
```

プロンプト挿入まで行う場合は、Hammerspoon をインストールし、`~/.hammerspoon/init.lua` に以下を追加します。

```lua
dofile("/path/to/KAS-project/hammerspoon/antigravity_ai_layer.lua")
```

その後、Hammerspoon の設定をリロードします。

## 設計原則

- 通常のタイピングは邪魔しない
- エージェント操作は明示的なレイヤーの内側に置く
- 停止/キャンセルは押しやすくする
- 承認と却下は明確な操作にする
- キーボードファームウェアとアプリ固有のプロンプト挙動を分離する
- 専用ハードウェアに進む前に、ソフトウェアで検証する

## 今後の予定

短期的な作業:

- v0.1 キーマップを実際の Antigravity セッションで試す
- 誤爆とよく使うコマンドを計測する
- 実際の開発ワークフローに基づいてプロンプトマクロを改善する
- `Stop`、`Approve`、`Request Changes` により慎重な物理操作が必要か検討する
- 他のマクロランナーへの対応を追加する

長期的な作業:

- AIエージェント専用マクロパッドを検討する
- 自律度、詳細度、コンテキスト範囲を調整する物理コントロールを追加する
- agentic IDE を日常的に使う開発者向けのハードウェアレイアウトを設計する
- Antigravity 固有のマッピングと、他の AI コーディング環境向けマッピングを比較する

## プロジェクトの段階

これは初期プロトタイプです。このリポジトリは議論、検証、改善のために使える状態ですが、完成品ではありません。

日常的にAIエージェントを使って開発している開発者からのフィードバックを歓迎します。
