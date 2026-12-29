local function raw_write()
  vim.cmd("silent! noa update")
end

return {
  load_commands = function()
    vim.api.nvim_create_user_command("RawWrite", raw_write, { desc = "Save without any formatting" })
  end
}
