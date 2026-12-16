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

-- Mon shop: locust_max is a consumable with increment 3, so AcquiredCount / ProviderCount
-- already is total max capacity (six AP ups => 18, not 6).
function locust_max_capacity()
  return Tracker:ProviderCountForCode("locust_max")
end

-- PopTracker $ rule: $locust_capacity_above|49 — capacity must reach the shop deposit (AP: >=).
function locust_capacity_above(threshold)
  local required = tonumber(threshold)
  if not required then
    return 0
  end
  if locust_max_capacity() >= required then
    return 1
  end
  return 0
end
