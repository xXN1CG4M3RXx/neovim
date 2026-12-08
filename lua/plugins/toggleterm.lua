-- Toggleterm: floating terminal + lazygit

local lazygit_terminal

return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { "<leader>t", "<cmd>ToggleTerm<CR>", desc = "Terminal" },
      {
        "<leader>gg",
        function()
          -- lazy.nvim loads the plugin on first keypress, then runs this
          local Terminal = require("toggleterm.terminal").Terminal
          if not lazygit_terminal then
            lazygit_terminal = Terminal:new({ cmd = "lazygit", direction = "float", hidden = true })
          end
          lazygit_terminal:toggle()
        end,
        desc = "lazygit",
      },
    },
    opts = {
      size = 15,
      open_mapping = false,
      direction = "horizontal",
      float_opts = { border = "rounded" },
    },
  },
}
