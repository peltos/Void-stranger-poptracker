-- Auto "GO" when DIS goal kit is complete (mirrors AP goal item set, minus interface / seals).

local GO_MODE_REQUIREMENTS = {
  "void_memory",
  "void_wings",
  "void_sword",
  "endless_void_rod",
  "brand_dis",
  "idol_lust",
  "idol_gluttony",
  "idol_wrath",
}

local function go_mode_ready()
  for _, code in ipairs(GO_MODE_REQUIREMENTS) do
    if Tracker:ProviderCountForCode(code) < 1 then
      return false
    end
  end
  return true
end

local function sync_go_mode()
  local item = Tracker:FindObjectForCode("go_mode")
  if not item then
    return
  end
  local ready = go_mode_ready()
  if item.Active ~= ready then
    item.Active = ready
  end
end

local function lock_go_mode_clicks(item)
  item.OnLeftClickFunc = function()
    sync_go_mode()
  end
  item.OnRightClickFunc = function()
    sync_go_mode()
  end
end

ScriptHost:AddWatchForCode("vs_go_mode", "*", function()
  sync_go_mode()
end)

-- Run once items are registered (this script loads after AddItems).
local go_item = Tracker:FindObjectForCode("go_mode")
if go_item then
  lock_go_mode_clicks(go_item)
  sync_go_mode()
end