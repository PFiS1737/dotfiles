---@class utils.keymap
local M = {}

---@param buffer any
---@return fun(mode: string|string[], lhs: string|string[], rhs: string|function, desc: string, soft?: boolean)
function M.create_map_for(buffer)
  return function(mode, lhs, rhs, desc, soft)
    mode = type(mode) == "string" and { mode } or mode ---@type string[]
    lhs = type(lhs) == "string" and { lhs } or lhs ---@type string[]
    for _, alhs in ipairs(lhs) do
      for _, amode in ipairs(mode) do
        if soft == true and vim.fn.maparg(alhs, amode, false, true) then
          return
        end
        vim.keymap.set(amode, alhs, rhs, { desc = desc, buffer = buffer })
      end
    end
  end
end

---@param buffer any
---@param mode string|string[]
---@return fun(lhs: string|string[], rhs: string|function, desc: string, soft?: boolean)
function M.create_map_for_mode(buffer, mode)
  return function(lhs, rhs, desc, soft)
    mode = type(mode) == "string" and { mode } or mode ---@type string[]
    lhs = type(lhs) == "string" and { lhs } or lhs ---@type string[]
    for _, alhs in ipairs(lhs) do
      for _, amode in ipairs(mode) do
        if soft == true and vim.fn.maparg(alhs, amode, false, true) then
          return
        end
        vim.keymap.set(amode, alhs, rhs, { desc = desc, buffer = buffer })
      end
    end
  end
end

return M
