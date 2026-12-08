local on_attach = require("custom.configs.lsp.on_attach")

return {
  lsp = {
    postgres_lsp = {
      cmd = { "postgres-language-server", "lsp-proxy" },
      on_attach = on_attach.default,
      filetypes = { "sql" },
    },
  }
}
