local on_attach = require("custom.configs.lsp.on_attach")

return {
  lsp = {
    rust = {
      cmd = { 'rust-analyzer' },
      filetypes = { 'rust' },
      on_attach = function(client, bufnr)
        on_attach.default(client, bufnr)
      end,
    }
  }
}
