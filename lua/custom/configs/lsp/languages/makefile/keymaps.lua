local function colors()
  local str = [[
# Colors
RESET = \e[0m
RED = \e[31m
GREEN = \e[32m
YELLOW = \e[33m
CYAN = \e[36m
MAGNETA = \e[35m

COLOR_LINE = $(1)$(2)$(RESET)
]]

  vim.api.nvim_paste(str, false, -1)
end

return {
  n = {
    colors = {
      key = "<leader>mc",
      action = colors,
      opts = { noremap = true, silent = true, desc = "Insert Makefile colors" }
    }
  }
}
