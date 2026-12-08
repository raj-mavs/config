local on_attach = require("custom.configs.lsp.on_attach")

return {
  lsp = {
    cssls = {
      cmd = { 'vscode-css-language-server', '--stdio' },
      filetypes = { 'css', 'scss', 'less' },
      init_options = { provideFormatter = true },
      single_file_support = true,
      settings = {
        css = { validate = true },
        scss = { validate = true },
        less = { validate = true },
      },
      on_attach = on_attach.default
    },
  }
}
