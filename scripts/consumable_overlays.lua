-- Badge shows number of Max Locust Up pickups; capacity for logic is AcquiredCount (+3 per pickup).

function sync_locust_max_overlay()
  local obj = Tracker:FindObjectForCode("locust_max")
  if not obj then
    return
  end
  local n = obj.AcquiredCount or 0
  if n > 0 then
    obj.BadgeText = "+" .. tostring(n)
  else
    obj.BadgeText = ""
  end
end

ScriptHost:AddWatchForCode("vs_locust_max_overlay", "locust_max", function()
  sync_locust_max_overlay()
end)

sync_locust_max_overlay()