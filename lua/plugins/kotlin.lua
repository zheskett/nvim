return {
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "kotlin-lsp" } },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        kotlin_language_server = false,
        kotlin_lsp = {},
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        ktlint = {
          stdin = false,
          tmpfile_format = "$FILENAME",
          args = { "--format", "--log-level=none", "$FILENAME" },
        },
      },
    },
  },
}
