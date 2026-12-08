---@param lsp_table table<string, vim.lsp.config>
local function lsp_configure(lsp_table)
  for k, v in pairs(lsp_table) do
    vim.lsp.config(k, v)
    vim.lsp.enable(k)
  end
end

---@param keymap table<string|string[], table<string, {key: string, action: string|function, opts: vim.keymap.set.Opts}>>
local function apply_mappings(keymap)
  for mode, config in pairs(keymap) do
    for _, cmd in pairs(config) do
      vim.keymap.set(mode, cmd.key, cmd.action, cmd.opts)
    end
  end
end

return {
  lsp_configure = lsp_configure,
  apply_mappings = apply_mappings
}

