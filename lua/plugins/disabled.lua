return {
  -- Disable file explorers
  {
    "nvim-neo-tree/neo-tree.nvim",
    enabled = false,
  },
  {
    "nvim-tree/nvim-tree.lua",
    enabled = false,
  },

  -- Disable Snacks explorer and dashboard, without
  -- disabling the other Snacks utilities.
  {
    "folke/snacks.nvim",
    opts = {
      explorer = { enabled = false },
      dashboard = { enabled = false },
    },
  },
}
