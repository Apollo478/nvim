return {
  -- Rose Pine
  {
    "rose-pine/neovim",
    name = "rose-pine",
    priority = 1000,
    opts = {},
  },

  -- Tokyo Night alternative
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    opts = {
      style = "night",
      styles = {
        functions = {},
      },
      sidebars = { "qf", "vista_kind", "terminal" },
      on_colors = function(colors)
        colors.hint = colors.orange
        colors.error = "#ff0000"
      end,
    },
  },

  -- Harpoon 2
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local harpoon = require("harpoon")
      harpoon:setup()

      local map = vim.keymap.set

      map("n", "<leader>a", function()
        harpoon:list():add()
      end)

      map("n", "<C-e>", function()
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end)

      for i, key in ipairs({ "<C-h>", "<C-j>", "<C-k>", "<C-l>" }) do
        map("n", key, function()
          harpoon:list():select(i)
        end)
      end

      map("n", "<C-S-P>", function()
        harpoon:list():prev()
      end)

      map("n", "<C-S-N>", function()
        harpoon:list():next()
      end)
    end,
  },

  -- Git Fugitive
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "G" },
  },

  -- Undotree
  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
  },

  -- vim-closer
  {
    "rstacruz/vim-closer",
    event = "InsertEnter",
  },

  -- Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "c",
        "cpp",
        "lua",
        "php",
        "javascript",
        "typescript",
        "vim",
        "vimdoc",
        "query",
      },
    },
  },
}
