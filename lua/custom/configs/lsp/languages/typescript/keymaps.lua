---@param attrs string[]
local function express_comment(attrs)
  local cmd = "<ESC>O/**<CR>"
  for _, attr in ipairs(attrs) do
    cmd = cmd .. attr .. " <CR>"
  end
  cmd = cmd .. "<BS>/<ESC>" .. #attrs .. "kA"
  return cmd
end

return {
  n = {
    ts_expect_error = {
      key = "<leader>je",
      action = "<ESC>O//@ts-expect-error ",
      opts = { noremap = true, silent = true, desc = "insert expects-errors" }
    },

    tsx_expect_error = {
      key = "<leader>jse",
      action = "<ESC>O{/** @ts-expect-error  */}<ESC>3hi",
      opts = { noremap = true, silent = true, desc = "insert tsx expects-errors" }
    },

    eslint_ts_disable = {
      key = "<leader>jd",
      action = "<ESC>O// eslint-disable-next-line ",
      opts = { noremap = true, silent = true, desc = "insert ts eslint disable" }
    },

    eslint_tsx_disable = {
      key = "<leader>jsd",
      action = "<ESC>O{/** eslint-disable-next-line */}<ESC>3hi",
      opts = { noremap = true, silent = true, desc = "insert ts eslint disable" }
    },

    ts_ignore_error = {
      key = "<leader>ji",
      action = "<ESC>O{/** eslint-disable-next-line */}<ESC>3hi",
      opts = { noremap = true, silent = true, desc = "insert ts eslint disable" }
    },

    tsx_ignore_error = {
      key = "<leader>jsi",
      action = "<ESC>O//@ts-ignore ",
      opts = { noremap = true, silent = true, desc = "insert tsx ignore-errors" }
    },

    js_doc = {
      key = "<leader>jc",
      action = "<ESC>O/**  */<ESC>2hi",
      opts = { noremap = true, silent = true, desc = "insert jsDoc" }
    },

    express_comment = {
      key = "<leader>pc",
      action = express_comment({ "@desc", "@route", "@method", "@access" }),
      opts = { noremap = true, silent = true, desc = "insert express/server comment" }
    },
  }
}
