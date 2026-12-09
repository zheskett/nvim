local dict_dir = vim.fn.stdpath("data") .. "/cspell"
local dict_file = dict_dir .. "/words.txt"
local config_file = dict_dir .. "/cspell.json"

local function ensure_files()
  vim.fn.mkdir(dict_dir, "p")
  if vim.fn.filereadable(dict_file) == 0 then
    io.open(dict_file, "w"):close()
  end
  if vim.fn.filereadable(config_file) == 0 then
    local f = assert(io.open(config_file, "w"))
    f:write(vim.json.encode({
      version = "0.2",
      language = "en",
      dictionaryDefinitions = { { name = "custom", path = dict_file, addWords = true } },
      dictionaries = { "custom" },
    }))
    f:close()
  end
end

ensure_files()

local function add_word()
  local word = vim.fn.expand("<cword>")
  if word == "" then
    return
  end

  local existing = {}
  local read = io.open(dict_file, "r")
  if read then
    for line in read:lines() do
      existing[line] = true
    end
    read:close()
  end

  if existing[word] then
    vim.notify("cspell: '" .. word .. "' already in dictionary")
    return
  end

  local write = io.open(dict_file, "a")
  if write then
    write:write(word .. "\n")
    write:close()
    vim.notify("cspell: added '" .. word .. "'")
    require("lint").try_lint()
  end
end

return {
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "cspell" } },
  },
  {
    "mfussenegger/nvim-lint",
    keys = {
      { "<leader>cw", add_word, desc = "Add word to cspell dictionary" },
    },
    opts = {
      events = { "BufWritePost", "BufReadPost" },
      linters_by_ft = {
        ["*"] = { "cspell" },
      },
      linters = {
        cspell = {
          args = {
            "lint",
            "--no-color",
            "--no-progress",
            "--no-summary",
            "--config",
            config_file,
            function()
              return "stdin://" .. vim.api.nvim_buf_get_name(0)
            end,
          },
        },
      },
    },
  },
}
