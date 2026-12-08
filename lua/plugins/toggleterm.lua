-- Toggleterm: floating terminal + lazygit

return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { "<leader>t", "<cmd>ToggleTerm<CR>", desc = "Terminal" },
    },
    opts = {
      size = 15,
      open_mapping = false,
      direction = "horizontal",
      float_opts = { border = "rounded" },
    },
    config = function(_, opts)
      require("toggleterm").setup(opts)

      -- lazygit in a floating terminal
      local Terminal = require("toggleterm.terminal").Terminal
      local lazygit = Terminal:new({ cmd = "lazygit", direction = "float", hidden = true })
      vim.keymap.set("n", "<leader>gg", function() lazygit:toggle() end, { desc = "lazygit" })
    end,
  },
}
