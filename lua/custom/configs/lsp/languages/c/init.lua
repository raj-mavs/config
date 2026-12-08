local on_attach = require("custom.configs.lsp.on_attach")

return {
  lsp = {
    clangd = {
      cmd = {
        "clangd",
        "--clang-tidy",
        "--background-index",
        "--enable-config"
      },
      on_attach = on_attach.default,
      filetypes = { "c", "cpp" }
    },
  }
}
