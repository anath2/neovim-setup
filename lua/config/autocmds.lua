vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
  pattern = "*",
  callback = function()
    local bufnr = vim.api.nvim_get_current_buf()
    if vim.bo[bufnr].modified then
      -- Don't reload if buffer has unsaved changes
      return
    end
    vim.cmd("checktime")
  end,
})

-- Add a manual toggle for autoread
vim.api.nvim_create_user_command("ToggleAutoread", function()
  vim.opt.autoread = not vim.opt.autoread:get()
  local status = vim.opt.autoread:get() and "enabled" or "disabled"
  vim.notify("Autoread " .. status, vim.log.levels.INFO)
end, {})

