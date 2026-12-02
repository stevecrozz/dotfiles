-- Native LSP: replaces syntastic, ALE, ctags, tagbar.
-- Language servers are installed with :Mason; anything installed there is
-- enabled automatically.
local servers = {
  "lua_ls", "ts_ls", "eslint", "jsonls", "yamlls", "bashls",
  "terraformls", "ruby_lsp", "graphql", "html", "cssls",
  -- "gopls", -- needs Go installed
}

return {
  {
    "mason-org/mason.nvim",
    cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonLog" },
    opts = {},
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      vim.lsp.config("lua_ls", {
        settings = { Lua = { diagnostics = { globals = { "vim" } } } },
      })

      require("mason-lspconfig").setup({
        ensure_installed = servers,
        automatic_enable = { exclude = { "stylua" } }, -- stylua is a formatter, via conform
      })

      vim.diagnostic.config({
        severity_sort = true,
        float = { border = "rounded", source = true },
        virtual_text = { spacing = 2, source = "if_many" },
      })

      -- Neovim 0.11 already maps: K hover, grn rename, gra code action,
      -- grr references, gri implementation, gO symbols, [d ]d diagnostics.
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user_lsp", { clear = true }),
        callback = function(ev)
          local function map(l, r, desc) vim.keymap.set("n", l, r, { buffer = ev.buf, desc = desc }) end
          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("<leader>cr", vim.lsp.buf.rename, "Rename")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
        end,
      })
    end,
  },

  -- Completion
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = "InsertEnter",
    opts = {
      keymap = { preset = "default" }, -- C-y accept, C-n/C-p select, C-space open
      appearance = { nerd_font_variant = "normal" },
      completion = {
        documentation = { auto_show = true },
        -- No Nerd Font installed: show the kind as text instead of an icon glyph
        menu = { draw = { columns = { { "label", "label_description", gap = 1 }, { "kind" } } } },
      },
      signature = { enabled = true },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
    },
  },

  -- Formatting (prettier uses the project's node_modules/.bin if present)
  {
    "stevearc/conform.nvim",
    cmd = "ConformInfo",
    keys = {
      { "<leader>cf", function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
        mode = { "n", "v" }, desc = "Format" },
    },
    opts = {
      formatters_by_ft = {
        javascript = { "prettier" }, javascriptreact = { "prettier" },
        typescript = { "prettier" }, typescriptreact = { "prettier" },
        json = { "prettier" }, yaml = { "prettier" }, css = { "prettier" },
        scss = { "prettier" }, html = { "prettier" }, markdown = { "prettier" },
        graphql = { "prettier" },
        lua = { "stylua" },
        terraform = { "terraform_fmt" },
      },
      -- Uncomment to format on save:
      -- format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
    },
  },
}
