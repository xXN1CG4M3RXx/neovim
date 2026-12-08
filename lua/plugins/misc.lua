-- Small quality-of-life plugins

return {
  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- Comment toggling (gc / gcc)
  { "numToStr/Comment.nvim", opts = {} },

  -- Auto-close brackets
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = { check_ts = true },
  },

  -- Indent guides
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      indent = { char = "│" },
      scope = { enabled = true },
    },
  },
}
