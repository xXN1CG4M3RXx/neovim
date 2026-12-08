-- Treesitter: syntax highlighting + indentation

return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
    main = "nvim-treesitter.configs",
    opts = {
      ensure_installed = {
        "lua", "vim", "vimdoc", "query",
        "typescript", "tsx", "javascript",
        "python", "java", "rust",
        "bash", "yaml", "json", "dockerfile",
        "markdown", "markdown_inline",
        "html", "css", "sql", "toml", "fish",
      },
      highlight = { enable = true },
      indent = { enable = true },
    },
  },
}
