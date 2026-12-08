local on_attach = require("custom.configs.lsp.on_attach")
local utils = require("custom.configs.lsp.utils")

local keymaps = require("custom.configs.lsp.languages.python.keymaps")

local function python_on_attach(client, bufnr)
  utils.apply_mappings(keymaps)
  on_attach.default(client, bufnr)
end

return {
  lsp = {
    ruff = {
      cmd = { 'ruff', 'server' },
      root_markers = { 'pyproject.toml', 'ruff.toml', '.ruff.toml', '.git' },
      filetypes = { "python" },
      on_attach = python_on_attach
    },

    pyright = {
      cmd = { 'pyright-langserver', '--stdio' },
      filetypes = { 'python' },
      root_markers = {
        'pyrightconfig.json',
        'pyproject.toml',
        'setup.py',
        'setup.cfg',
        'requirements.txt',
        'Pipfile',
      },
      on_attach = python_on_attach
    },

    -- djlsp = {
    --   cmd = { 'djlsp' },
    --   filetypes = { 'html', 'htmldjango' },
    --   root_markers = {
    --     'pyrightconfig.json',
    --     'pyproject.toml',
    --     'setup.py',
    --     'setup.cfg',
    --     'requirements.txt',
    --     'Pipfile',
    --   },
    --   on_attach = on_attach
    -- }
  }
}
