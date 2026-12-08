local utils = require("custom.configs.lsp.utils")

local function strikethrough()
  local curr = vim.api.nvim_get_current_line()

  local strikethroughRegex = "^(%s*)~~(.-)%s*~~%s*$"

  local ok, _, indent, line = string.find(curr, strikethroughRegex)

  if ok ~= nil then
    vim.api.nvim_set_current_line(utils.defaultString(indent) .. utils.defaultString(line))
    return
  end

  local indentRegex = "^(%s*)(.-)%s*$"

  _, _, indent, line = string.find(curr, indentRegex)

  vim.api.nvim_set_current_line(utils.defaultString(indent) .. "~~" .. utils.defaultString(line) .. "~~" .. "  ")
end

return {
  n = {
    strikethrough = {
      key = "<leader>ms",
      action = strikethrough,
      opts = { noremap = true, silent = true, desc = "Toogle Markdown Strikethrough" }
    }
  }
}
