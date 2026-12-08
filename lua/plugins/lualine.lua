-- Lualine: minimal statusline

return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local p = vim.g.noctalia_palette or {}
      local accent = p.active_border_color or "#6fd3d9"
      local surface = p.color0 or "#0a3a44"
      local bg = p.background or "#032a33"
      local fg = p.foreground or "#e9eded"
      local comment = p.color8 or "#5f7070"
      local green = p.color2 or "#6fd3d9"
      local purple = p.color4 or "#7d96ff"
      local red = p.color1 or "#ff6b7a"
      local blue = p.color3 or "#4fa8e8"
      local lightblue = p.color6 or "#8fc4f5"

      local theme = {
        normal = { a = { fg = bg, bg = accent }, b = { fg = fg, bg = surface }, c = { fg = fg, bg = "none" } },
        insert = { a = { fg = bg, bg = green }, b = { fg = fg, bg = surface }, c = { fg = fg, bg = "none" } },
        visual = { a = { fg = bg, bg = purple }, b = { fg = fg, bg = surface }, c = { fg = fg, bg = "none" } },
        replace = { a = { fg = bg, bg = red }, b = { fg = fg, bg = surface }, c = { fg = fg, bg = "none" } },
        command = { a = { fg = bg, bg = blue }, b = { fg = fg, bg = surface }, c = { fg = fg, bg = "none" } },
        terminal = { a = { fg = bg, bg = lightblue }, b = { fg = fg, bg = surface }, c = { fg = fg, bg = "none" } },
        inactive = { a = { fg = comment, bg = surface }, b = { fg = comment, bg = surface }, c = { fg = comment, bg = "none" } },
      }

      require("lualine").setup({
        options = {
          theme = theme,
          component_separators = { left = "", right = "" },
          section_separators = { left = "", right = "" },
          globalstatus = true,
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff" },
          lualine_c = { { "filename", path = 1 } },
          lualine_x = { "diagnostics" },
          lualine_y = { "filetype" },
          lualine_z = { "location" },
        },
      })
    end,
  },
}
