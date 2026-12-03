local M = {}

function M.greet(name)
  local unused_local = 1
  return "hello " .. tostring(name)
end

return M
