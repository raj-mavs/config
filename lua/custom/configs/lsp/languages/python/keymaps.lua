local opts = { noremap = true, silent = true, desc = "Type Ignore" }
local action = "<ESC>A #type: ignore<ESC><CR>"

return {
  n = {
    type_ignore = {
      key = "<leader>tt",
      action = action,
      opts = opts
    }
  },
  i = {
    type_ignore = {
      key = "<C-t>",
      action = action,
      opts = opts
    }
  }
}
