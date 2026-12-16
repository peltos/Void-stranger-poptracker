-- Void Stranger PopTracker — entry point
-- Pack docs: https://github.com/black-sliver/PopTracker/blob/master/doc/PACKS.md

ENABLE_DEBUG_LOG = true

local variant = Tracker.ActiveVariantUID
IS_ITEMS_ONLY = variant:find("itemsonly") ~= nil

print("-- Void Stranger Tracker --")
print("Loaded variant: " .. tostring(variant))

ScriptHost:LoadScript("scripts/logic/logic.lua")

Tracker:AddItems("items/items.jsonc")
ScriptHost:LoadScript("scripts/go_mode.lua")
ScriptHost:LoadScript("scripts/consumable_overlays.lua")

if not IS_ITEMS_ONLY then
  Tracker:AddMaps("maps/maps.jsonc")
  Tracker:AddLocations("locations/locations.jsonc")
end

Tracker:AddLayouts("layouts/items.jsonc")
Tracker:AddLayouts("layouts/maps.jsonc")
Tracker:AddLayouts("layouts/tracker.jsonc")
Tracker:AddLayouts("layouts/broadcast.jsonc")

-- Archipelago autotracking
if PopVersion and PopVersion >= "0.18.0" then
  ScriptHost:LoadScript("scripts/autotracking.lua")
end
