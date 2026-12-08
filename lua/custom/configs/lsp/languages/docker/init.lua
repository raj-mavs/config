local on_attach = require("custom.configs.lsp.on_attach")

local docker_compose_regex = "docker%-compose%-?.*%.ya?ml"

local function add_file_type()
  vim.filetype.add({
    pattern = {
      [docker_compose_regex] = "yaml.docker-compose",
    },
  })
end

local lsp = {
  docker = {
    cmd = { 'docker-language-server', 'start', '--stdio' },
    filetypes = { 'yaml.docker-compose', "dockerfile" },
    get_language_id = function(_, filetype)
      if filetype == "yaml.docker-compose" then
        return "dockercompose"
      end

      return filetype
    end,
    on_attach = on_attach.default,
    root_dir = function(_, on_dir)
      local filetype = vim.bo.filetype

      if filetype == "yaml.docker-compose" or filetype == "dockerfile" then
        on_dir(vim.fn.getcwd())
      end
    end,
  },
  dockerfile = {
    cmd = { 'docker-langserver', '--stdio' },
    filetypes = { "dockerfile" },
    on_attach = on_attach.default,
    root_markers = { 'Dockerfile' }
  }
}

return {
  lsp = lsp,
  utils = {
    add_file_type = add_file_type,
  },
}
