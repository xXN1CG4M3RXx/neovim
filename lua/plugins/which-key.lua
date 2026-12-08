-- Which-key: keybinding hints

return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>f", group = "Find / Format" },
        { "<leader>g", group = "Git" },
        { "<leader>h", group = "Hunks" },
      },
    },
  },
}
