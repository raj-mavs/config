local on_attach = require("custom.configs.lsp.on_attach")
local utils = require("custom.configs.lsp.utils")

local keymaps = require("custom.configs.lsp.languages.makefile.keymaps")

return {
  lsp = {
    make = {
      cmd = { 'make-ls' },
      filetypes = { 'make' },
      on_attach = function(client, bufnr)
        utils.apply_mappings(keymaps)
        on_attach.default(client, bufnr)
      end,
      root_markers = {
        "Makefile", "makefile", "GNUmakefile",
      },
    }
  }
}
