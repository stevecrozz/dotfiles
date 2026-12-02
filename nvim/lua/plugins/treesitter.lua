-- Syntax highlighting/indent for all languages: replaces vim-javascript,
-- vim-jsx-pretty, vim-graphql, vim-terraform, etc.
return {
  "nvim-treesitter/nvim-treesitter",
  -- "master" is the stable branch for Neovim 0.11. When you move to 0.12+,
  -- switch to the "main" branch (its setup API is different).
  branch = "master",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" },
  cmd = { "TSUpdate", "TSUpdateSync", "TSInstall", "TSInstallSync", "TSInstallInfo" },
  main = "nvim-treesitter.configs",
  opts = {
    ensure_installed = {
      "bash", "css", "diff", "dockerfile", "git_config", "gitcommit", "go",
      "graphql", "hcl", "html", "javascript", "jsdoc", "json", "lua", "luadoc",
      "markdown", "markdown_inline", "python", "query", "regex", "ruby", "scss",
      "sql", "terraform", "toml", "tsx", "typescript", "vim", "vimdoc", "yaml",
    },
    auto_install = true,
    highlight = { enable = true },
    -- Ruby keeps Vim's own indent rules (the g:ruby_indent_* settings)
    indent = { enable = true, disable = { "ruby" } },
    incremental_selection = {
      enable = true,
      keymaps = { init_selection = "<C-space>", node_incremental = "<C-space>", node_decremental = "<bs>" },
    },
  },
}
