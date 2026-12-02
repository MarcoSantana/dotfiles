return {
  -- Otter.nvim: LSP features for code blocks in markdown
  {
    "jmbuhr/otter.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
    },
    opts = {
      buffers = {
        set_filetype = true,
      },
    },
    config = function(_, opts)
      local otter = require("otter")
      otter.setup(opts)

      -- Automatically activate otter in markdown files
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "markdown" },
        callback = function()
          otter.activate({ "lua", "ruby", "clojure" })
        end,
      })
    end,
  },

  -- Grammar checking via LanguageTool (ltex-ls) with native persistent dictionaries
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ltex = {
          filetypes = { "markdown", "text", "gitcommit" },
          settings = {
            ltex = {
              enabled = { "markdown", "text", "gitcommit" },
              language = "es",
              additionalRules = {
                enablePickyRules = true,
                motherTongue = "es",
              },
              dictionary = {
                ["es"] = { ":" .. vim.fn.expand("~/.config/nvim/ltex/es.dict.txt") },
                ["en-US"] = { ":" .. vim.fn.expand("~/.config/nvim/ltex/en.dict.txt") },
              },
              disabledRules = {
                ["es"] = { ":" .. vim.fn.expand("~/.config/nvim/ltex/es.disable.txt") },
                ["en-US"] = { ":" .. vim.fn.expand("~/.config/nvim/ltex/en.disable.txt") },
              },
            },
          },
        },
      },
    },
  },

  -- Auto-fix markdown lint on format/save with markdownlint-cli2
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        ["markdownlint-cli2"] = {
          condition = function()
            return true
          end,
        },
      },
      formatters_by_ft = {
        markdown = { "prettier", "markdownlint-cli2" },
        ["markdown.mdx"] = { "prettier", "markdownlint-cli2" },
      },
    },
  },
}
