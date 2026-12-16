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
