-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd({ "BufWinLeave", "BufWinEnter" }, {
  group = vim.api.nvim_create_augroup("persistent_folds", { clear = true }),
  desc = "Save and restore folds for named file buffers",
  callback = function(event)
    if vim.bo[event.buf].buftype ~= "" or vim.api.nvim_buf_get_name(event.buf) == "" then
      return
    end

    -- The old default view can restore the LSP fold expression.
    if event.event == "BufWinLeave" then
      vim.cmd("mkview 1")
    else
      local view = vim.fn.winsaveview()
      vim.cmd("silent! loadview 1")
      vim.fn.winrestview(view)
    end
  end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
  group = vim.api.nvim_create_augroup("rust_autosave", { clear = true }),
  desc = "Save Rust edits for rust-analyzer's on-save check",
  nested = true,
  callback = function(event)
    local buf = event.buf
    local opts = vim.bo[buf]
    if opts.filetype == "rust" and opts.buftype == "" and not opts.readonly and vim.api.nvim_buf_get_name(buf) ~= "" then
      local vars = vim.b[buf]
      local autoformat = vars.autoformat
      vars.autoformat = false
      local ok, err = pcall(vim.cmd.update)
      vars.autoformat = autoformat
      if not ok then
        error(err, 0)
      end
    end
  end,
})
