-- Bufferline: IDE-style file tabs

return {
  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        mode = "buffers",
        diagnostics = "nvim_lsp",
        show_close_icon = false,
        show_buffer_icons = true,
        separator_style = "thin",
        offsets = {
          { filetype = "neo-tree", text = "Files", highlight = "Directory", separator = true },
        },
      },
    },
  },
}
