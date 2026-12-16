-- Archipelago autotracking for Void Stranger

ScriptHost:LoadScript("scripts/autotracking/item_mapping.lua")
ScriptHost:LoadScript("scripts/autotracking/location_mapping.lua")

CUR_INDEX = -1

local function reset_item(item_code, item_type)
  local obj = Tracker:FindObjectForCode(item_code)
  if not obj then
    return
  end
  if item_type == "toggle" or item_type == "toggle_badged" then
    obj.Active = false
  elseif item_type == "progressive" or item_type == "progressive_toggle" then
    obj.CurrentStage = 0
    obj.Active = false
  elseif item_type == "consumable" then
    obj.AcquiredCount = 0
  end
end

local function increment_item(item_code, item_type, multiplier)
  local obj = Tracker:FindObjectForCode(item_code)
  if not obj then
    return
  end
  multiplier = multiplier or 1
  if item_type == "toggle" or item_type == "toggle_badged" then
    obj.Active = true
  elseif item_type == "progressive" or item_type == "progressive_toggle" then
    if obj.Active then
      obj.CurrentStage = obj.CurrentStage + 1
    else
      obj.Active = true
    end
  elseif item_type == "consumable" then
    obj.AcquiredCount = obj.AcquiredCount + (obj.Increment or 1) * multiplier
  end
end

function onClear(slot_data)
  Tracker.BulkUpdate = true
  CUR_INDEX = -1

  for _, mapping_entry in pairs(ITEM_MAPPING) do
    for _, item_table in ipairs(mapping_entry) do
      reset_item(item_table[1], item_table[2])
    end
  end

  for _, mapping_entry in pairs(LOCATION_MAPPING) do
    for _, location_table in ipairs(mapping_entry) do
      local location_code = location_table[1]
      if location_code and location_code:sub(1, 1) == "@" then
        local obj = Tracker:FindObjectForCode(location_code)
        if obj then
          obj.AvailableChestCount = obj.ChestCount
        end
      end
    end
  end

  Tracker.BulkUpdate = false
  if sync_locust_max_overlay then
    sync_locust_max_overlay()
  end
end

function onItem(index, item_id, item_name, player_number)
  if index <= CUR_INDEX then
    return
  end
  CUR_INDEX = index

  local mapping_entry = ITEM_MAPPING[item_id]
  if not mapping_entry then
    return
  end
  for _, item_table in ipairs(mapping_entry) do
    increment_item(item_table[1], item_table[2], item_table[3] or 1)
  end
end

function onLocation(location_id, location_name)
  local mapping_entry = LOCATION_MAPPING[location_id]
  if not mapping_entry then
    if ENABLE_DEBUG_LOG then
      print(string.format("void location: unmapped id %s (%s)", tostring(location_id), tostring(location_name)))
    end
    return
  end
  for _, location_table in ipairs(mapping_entry) do
    local location_code = location_table[1]
    if location_code and location_code:sub(1, 1) == "@" then
      local obj = Tracker:FindObjectForCode(location_code)
      if obj then
        obj.AvailableChestCount = obj.AvailableChestCount - 1
      elseif ENABLE_DEBUG_LOG then
        print(string.format("void location: no tracker object for %s (id %s)", location_code, tostring(location_id)))
      end
    end
  end
end

Archipelago:AddClearHandler("void clear", onClear)
Archipelago:AddItemHandler("void item", onItem)
Archipelago:AddLocationHandler("void location", onLocation)
