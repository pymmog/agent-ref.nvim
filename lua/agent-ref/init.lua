local M = {}

M.config = {}

local defaults = {
  keymap = "<leader>yr",
  register = "+",
  notify = true,
}

function M.copy_ref()
  local start_line = vim.fn.line("v")
  local end_line = vim.fn.line(".")
  if start_line > end_line then
    start_line, end_line = end_line, start_line
  end

  -- Get path relative to cwd
  local filepath = vim.fn.expand("%:.")

  local ref
  if start_line == end_line then
    ref = filepath .. ":" .. start_line
  else
    ref = filepath .. ":" .. start_line .. "-" .. end_line
  end

  vim.fn.setreg(M.config.register, ref)

  if M.config.notify then
    vim.notify("Copied: " .. ref)
  end

  -- Exit visual mode
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
end

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", defaults, opts or {})

  vim.keymap.set("v", M.config.keymap, M.copy_ref, { desc = "Copy file:lines ref" })
end

return M
