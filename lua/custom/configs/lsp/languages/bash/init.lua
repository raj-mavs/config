local on_attach = require("custom.configs.lsp.on_attach")

local function add_file_type()
  vim.filetype.add({
    pattern = {
      [".*/%.bash_.*"] = "bash",
      [".*/%.bashrc%..*"] = "bash",
    },
  })
end

return {
  lsp = {
    bashls = {
      cmd = { 'bash-language-server', 'start' },
      filetypes = { 'bash', 'sh' },
      on_attach = on_attach.default,
    }
  },
  utils = {
    add_file_type = add_file_type
  }
}
