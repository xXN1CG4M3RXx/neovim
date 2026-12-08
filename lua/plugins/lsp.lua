-- LSP: mason (server manager) + native vim.lsp.config (nvim 0.11+ API)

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
            "rust_analyzer", -- Rust
            -- jdtls is NOT here: installed manually (mason registry pins a dead
            -- snapshot URL) — see the jdtls setup below.
          },
          -- Off: otherwise mason tries to auto-install jdtls (enabled but not in
          -- mason) and fails with the dead URL on every buffer event.
          automatic_installation = false,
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
        "ts_ls", "pyright", "dockerls", "yamlls", "jsonls", "bashls", "marksman", "rust_analyzer",
      }

      for _, server in ipairs(servers) do
        vim.lsp.config(server, {
          capabilities = capabilities,
          on_attach = on_attach,
        })
        vim.lsp.enable(server)
      end

      -- lua_ls: disable telemetry, know about vim globals
      vim.lsp.config("lua_ls", {
        capabilities = capabilities,
        on_attach = on_attach,
        settings = {
          Lua = {
            workspace = { checkThirdParty = false },
            telemetry = { enable = false },
            diagnostics = { globals = { "vim" } },
          },
        },
      })
      vim.lsp.enable("lua_ls")

      -- jdtls: installed manually (the mason registry pins a dead snapshot URL)
            -- tarball extracted to ~/.local/share/nvim/jdtls/
            local jdtls_dir = vim.fn.stdpath("data") .. "/jdtls"
            local launcher = vim.fn.glob(jdtls_dir .. "/plugins/org.eclipse.equinox.launcher_*.jar")
            if launcher ~= "" then
              vim.lsp.config("jdtls", {
                capabilities = capabilities,
                on_attach = on_attach,
                cmd = {
                  "java",
                  "-Declipse.application=org.eclipse.jdt.ls.core.id1",
                  "-Dosgi.bundles.defaultStartLevel=4",
                  "-Declipse.product=org.eclipse.jdt.ls.core.product",
                  "-Dlog.level=ALL",
                  "-Xmx1G",
                  "-jar", launcher,
                  "-configuration", jdtls_dir .. "/config_linux",
                  "-data", jdtls_dir .. "/workspace",
                },
              })
              vim.lsp.enable("jdtls")
            end
    end,
  },
}