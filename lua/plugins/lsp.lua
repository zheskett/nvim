return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- Keep LazyVim's initial folds instead of replacing them on LSP attach.
      folds = { enabled = false },
      inlay_hints = {
        enabled = false,
      },
    },
  },
  {
    "folke/noice.nvim",
    opts = function(_, opts)
      opts.routes = opts.routes or {}
      table.insert(opts.routes, {
        filter = {
          event = "lsp",
          kind = "progress",
          cond = function(message)
            return vim.tbl_get(message.opts, "progress", "client") == "pyright"
          end,
        },
        opts = { skip = true },
      })
    end,
  },
}
