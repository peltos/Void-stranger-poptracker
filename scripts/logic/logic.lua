function has(code)
  return Tracker:ProviderCountForCode(code) > 0
end

function has_all(...)
  for i = 1, select("#", ...) do
    if not has(select(i, ...)) then
      return false
    end
  end
  return true
end

-- Expose for PopTracker rule strings ($has|code)
function has_item(code)
  return has(code)
end

function go_mode()
  return has("go_mode")
end

-- Mon shop deposits: each Max Locust Up adds 3 capacity (AP locust_max consumable).
local LOCUST_CAPACITY_PER_MAX_ITEM = 3

function locust_max_capacity()
  return Tracker:ProviderCountForCode("locust_max") * LOCUST_CAPACITY_PER_MAX_ITEM
end

-- PopTracker $ rule: $locust_capacity_above|21
function locust_capacity_above(threshold)
  local required = tonumber(threshold)
  if not required then
    return 0
  end
  if locust_max_capacity() > required then
    return 1
  end
  return 0
end
