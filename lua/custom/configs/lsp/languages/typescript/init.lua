local utils = require("custom.utils")

local on_attach = require("custom.configs.lsp.on_attach")
local lsp_utils = require("custom.configs.lsp.utils")

local keymaps = require("custom.configs.lsp.languages.typescript.keymaps")

local TsFileTypes = { "javascript", "typescript" }
local ReactFileTypes = { "javascriptreact", "typescriptreact" }

local function ts_on_attach(_, bufnr)
  lsp_utils.apply_mappings(keymaps)
  on_attach.prettier(_, bufnr)
end

local function non_deno_root_dir(bufnr, on_dir)
  local root_markers = { 'package-lock.json', 'yarn.lock', 'pnpm-lock.yaml', 'bun.lockb', 'bun.lock' }
  root_markers = { root_markers, { '.git' } }

  local deno_root = vim.fs.root(bufnr, { 'deno.json', 'deno.jsonc' })
  local deno_lock_root = vim.fs.root(bufnr, { 'deno.lock' })
  local project_root = vim.fs.root(bufnr, root_markers)

  if
      (deno_lock_root and (not project_root or #deno_lock_root > #project_root))
      or (deno_root and (not project_root or #deno_root >= #project_root))
  then
    return
  end

  on_dir(project_root or vim.fn.getcwd())
end

return {
  lsp = {
    tailwindcss = {
      cmd = { 'tailwindcss-language-server', "--stdio" },
      filetypes = ReactFileTypes,
      on_attach = on_attach.prettier,
      root_dir = function(bufnr, on_dir)
        local root_markers = { 'tailwind.config.js', 'tailwind.config.ts' }
        local project_root = vim.fs.root(bufnr, root_markers)

        if (project_root) then
          on_dir(project_root)
        end
      end,
    },

    -- deno_ls = {
    --   cmd = { 'deno', 'lsp' },
    --   cmd_env = { NO_COLOR = true },
    --   filetypes = {
    --     'javascript',
    --     'javascriptreact',
    --     'typescript',
    --     'typescriptreact',
    --   },
    --
    --   root_dir = function(bufnr, on_dir)
    --     local root_markers = { 'deno.lock', 'deno.json', 'deno.jsonc' }
    --     root_markers = { root_markers, { '.git' } }
    --     local deno_root = vim.fs.root(bufnr, { 'deno.json', 'deno.jsonc' })
    --     local deno_lock_root = vim.fs.root(bufnr, { 'deno.lock' })
    --     local project_root = vim.fs.root(bufnr, root_markers)
    --
    --     if
    --         (deno_lock_root and (not project_root or #deno_lock_root > #project_root))
    --         or (deno_root and (not project_root or #deno_root >= #project_root))
    --     then
    --       on_dir(project_root or deno_lock_root or deno_root)
    --     end
    --   end,
    -- },

    ts_ls = {
      cmd = { "typescript-language-server", "--stdio" },
      on_attach = ts_on_attach,
      filetypes = utils.extend(TsFileTypes, ReactFileTypes),
      root_dir = non_deno_root_dir
    },
  }
}
