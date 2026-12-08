local action = "<ESC>oif err != nil {<CR>}<ESC>O"

local opts = {
  noremap = true,
  silent = true,
  desc = "Error Block"
}

return {
  n = {
    error = {
      key = "<leader>ee",
      action = action,
      opts = opts,
    },
  },
  i = {
    error = {
      key = "<C-e>",
      action = action,
      opts = opts,
    }
  }
}
