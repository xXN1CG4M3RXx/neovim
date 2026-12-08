-- LSP: mason (server manager) + lspconfig (clients)

return {
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    opts = {
      ensure_installed = {
        -- formatters (used by conform.nvim)
        "prettierd", "black", "stylua", "shfmt", "taplo",
      },
    },
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "ts_ls",        -- TypeScript / JavaScript / React
        "pyright",      -- Python
        "lua_ls",       -- Lua
        "dockerls",     -- Dockerfile
        "yamlls",       -- YAML
        "jsonls",       -- JSON
        "bashls",       -- Bash
        "marksman",     -- Markdown
        "jdtls",        -- Java (m320)
        "rust_analyzer", -- Rust
      },
      automatic_installation = true,
    },
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      local lspconfig = require("lspconfig")
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      local on_attach = function(_, bufnr)
        local map = function(keys, fn, desc)
          vim.keymap.set("n", keys, fn, { buffer = bufnr, desc = desc })
        end
        map("gd", vim.lsp.buf.definition, "Go to definition")
        map("K", vim.lsp.buf.hover, "Hover")
        map("gr", vim.lsp.buf.references, "References")
        map("gi", vim.lsp.buf.implementation, "Implementation")
        map("<leader>rn", vim.lsp.buf.rename, "Rename")
        map("<leader>ca", vim.lsp.buf.code_action, "Code action")
      end

      local servers = {
        ts_ls = {},
        pyright = {},
        lua_ls = {
          settings = {
            Lua = {
              workspace = { checkThirdParty = false },
              telemetry = { enable = false },
              diagnostics = { globals = { "vim" } },
            },
          },
        },
        dockerls = {},
        yamlls = {},
        jsonls = {},
        bashls = {},
        marksman = {},
        rust_analyzer = {},
      }

      for server, opts in pairs(servers) do
        opts.capabilities = capabilities
        opts.on_attach = on_attach
        lspconfig[server].setup(opts)
      end

      -- jdtls needs a workspace data dir
      lspconfig.jdtls.setup({
        capabilities = capabilities,
        on_attach = on_attach,
        cmd = {
          "jdtls",
          "-data", vim.fn.stdpath("data") .. "/jdtls/workspace",
        },
      })
    end,
  },
}
