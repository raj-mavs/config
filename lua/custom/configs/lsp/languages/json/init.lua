local on_attach = require("custom.configs.lsp.on_attach")

local schemas = require('schemastore').json.schemas()

return {
  lsp = {
    jsonls = {
      cmd = { "vscode-json-language-server", "--stdio" },
      on_attach = on_attach.prettier,
      settings = {
        json = {
          schemas = schemas,
          validate = { enable = true },
        },
      },
      filetypes = { "json", "jsonc" },
    }
  }
}
