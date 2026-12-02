return {
  -- Fuzzy finder: replaces ctrlp, buffergator, tagbar
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
      { "<C-p>", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Grep (needs ripgrep)" },
      { "<leader>fw", "<cmd>Telescope grep_string<cr>", desc = "Word under cursor" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
      { "<leader>b", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
      { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help" },
      { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Symbols (outline)" },
      { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics" },
      { "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Keymaps" },
      { "<leader>f.", "<cmd>Telescope resume<cr>", desc = "Resume last picker" },
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          file_ignore_patterns = { "^.git/", "node_modules/", "vendor/bundle/" },
        },
      })
      pcall(telescope.load_extension, "fzf")
    end,
  },

  -- Jump anywhere: replaces easymotion
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = { modes = { search = { enabled = false } } },
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash treesitter select" },
    },
  },

  -- ys/cs/ds surround mappings, same keys as vim-surround
  { "kylechui/nvim-surround", version = "^3.0.0", event = "VeryLazy", opts = {} },

  -- Kept from the old setup: :Subvert and crs/crc/cru case coercion
  { "tpope/vim-abolish", event = "VeryLazy" },

  -- Auto-detect indent settings per file
  { "tpope/vim-sleuth", event = { "BufReadPre", "BufNewFile" } },
}
