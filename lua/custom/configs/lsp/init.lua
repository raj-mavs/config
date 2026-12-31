local utils = require("custom.configs.lsp.utils")

local lsps = {}

lsps.bash = require("custom.configs.lsp.languages.bash.init")
lsps.c = require("custom.configs.lsp.languages.c.init")
lsps.css = require("custom.configs.lsp.languages.css.init")
lsps.docker = require("custom.configs.lsp.languages.docker.init")
lsps.golang = require("custom.configs.lsp.languages.golang.init")
lsps.html = require("custom.configs.lsp.languages.html.init")
lsps.json = require("custom.configs.lsp.languages.json.init")
lsps.lua = require("custom.configs.lsp.languages.lua.init")
lsps.makefile = require("custom.configs.lsp.languages.makefile.init")
lsps.markdown = require("custom.configs.lsp.languages.markdown.init")
lsps.python = require("custom.configs.lsp.languages.python.init")
lsps.sql = require("custom.configs.lsp.languages.sql.init")
lsps.typescript = require("custom.configs.lsp.languages.typescript.init")
lsps.rust = require("custom.configs.lsp.languages.rust.init")

return {
  load_lsp = function()
    for _, lsp in pairs(lsps) do
      utils.lsp_configure(lsp.lsp)
    end

    -- vim.api.nvim_create_autocmd('LspAttach', {
    --   callback = function(args)
    --     local client = vim.lsp.get_client_by_id(args.data.client_id)
    --     if client and client.server_capabilities.completionProvider then
    --       vim.lsp.completion.enable(true, args.data.client_id, args.buf, { autotrigger = true })
    --     end
    --   end,
    -- })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "*",
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })

    lsps.bash.utils.add_file_type()
    lsps.docker.utils.add_file_type()

    vim.diagnostic.config({ virtual_text = true, float = true, virtual_lines = true })

    require("core.utils").load_mappings "lspconfig"
  end,
}
