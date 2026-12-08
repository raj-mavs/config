local on_attach = require("custom.configs.lsp.on_attach")
local utils = require("custom.configs.lsp.utils")

local keymaps = require("custom.configs.lsp.languages.markdown.keymaps")

return {
  lsp = {
    marksman = {
      cmd = { 'marksman', 'server' },
      filetypes = { 'markdown' },
      on_attach = function(client, bufnr)
        utils.apply_mappings(keymaps)
        on_attach.default(client, bufnr)
      end,
      single_file_support = true
    }
  }
}
