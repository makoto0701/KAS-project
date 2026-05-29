-- Antigravity IDE AI Layer v0.1
--
-- Pair this with karabiner/antigravity-ai-layer.json.
-- Karabiner turns Caps + key into Hyper + key.
-- Hammerspoon turns Hyper + key into prompt insertion.

local hyper = {"cmd", "ctrl", "alt", "shift"}

local prompts = {
  y = "Create an implementation plan before editing files. Identify the files you expect to touch, the tests or checks you will run, and any risks or assumptions.",
  r = "Review the current artifact or diff for bugs, regressions, missing tests, maintainability issues, and risky assumptions. Lead with concrete findings.",
  f = "Fix the current error, failing test, or diagnostic. Explain the root cause briefly, then make the smallest safe change and verify it.",
  t = "Run the relevant tests. If coverage is missing for the changed behavior, add focused tests first, then run them.",
  d = "Show the current diff and summarize the behavioral changes, risk areas, and recommended next verification step.",
  a = "Use the current selection, active file, terminal output, and related files as context for the next step. Ask only if a necessary piece of context is missing.",
  delete = "Request changes. Explain what should be changed, why, and what acceptance criteria must be met before approval.",
  space = "Continue with the next appropriate step. If approval is required, pause and explain exactly what needs review.",
  ["return"] = "Approve this plan or artifact and proceed with the implementation. Keep the change focused and verify it."
}

local function pasteText(text)
  local oldClipboard = hs.pasteboard.getContents()
  hs.pasteboard.setContents(text)
  hs.eventtap.keyStroke({"cmd"}, "v", 0)
  hs.timer.doAfter(0.4, function()
    if oldClipboard then
      hs.pasteboard.setContents(oldClipboard)
    end
  end)
end

local function bindPrompt(key, prompt)
  hs.hotkey.bind(hyper, key, function()
    pasteText(prompt)
  end)
end

for key, prompt in pairs(prompts) do
  bindPrompt(key, prompt)
end

hs.alert.show("Antigravity AI Layer loaded")
