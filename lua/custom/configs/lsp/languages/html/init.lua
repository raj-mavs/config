local on_attach = require("custom.configs.lsp.on_attach")

return {
  lsp = {
    html = {
      cmd = { 'vscode-html-language-server', '--stdio' },
      filetypes = { 'html', 'templ' },
      on_attach = on_attach.default,
      single_file_support = true,
      init_options = {
        provideFormatter = true,
        embeddedLanguages = { css = true, javascript = true },
        configurationSection = { 'html', 'css', 'javascript' },
      }
    }
  }
}
