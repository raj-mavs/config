local on_attach = require("custom.configs.lsp.on_attach")

return {
  lsp = {
    bashls = {
      cmd = { 'bash-language-server', 'start' },
      filetypes = { 'bash', 'sh' },
      on_attach = on_attach.default,
    }
  }
}

