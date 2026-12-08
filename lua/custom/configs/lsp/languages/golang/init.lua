local on_attach = require("custom.configs.lsp.on_attach")
local utils = require("custom.configs.lsp.utils")

local keymaps = require("custom.configs.lsp.languages.golang.keymaps")

local lsp = {
  gopls = {
    on_attach = function(client, bufnr)
      utils.apply_mappings(keymaps)
      on_attach.default(client, bufnr)
    end,

    cmd = { "gopls" },
    filetypes = { "go", "gomod" },
    settings = {
      gopls = {
        completeUnimported = true,
        usePlaceholders = true,
        analyses = {
          unusedparams = true,
        },
      },
    }
  },
  -- templ = {
  --   cmd = { 'templ', 'lsp' },
  --   filetypes = { 'templ' },
  --   root_markers = { 'go.work', 'go.mod', '.git' },
  -- }
}

return {
  lsp = lsp
}
