local opt = vim.opt

-- Indentation
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2

-- UI
opt.number = true
opt.signcolumn = "yes"      -- keep gutter steady for git/diagnostic signs
opt.wrap = false
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.termguicolors = true
opt.cursorline = true
opt.scrolloff = 5
opt.splitright = true
opt.splitbelow = true

-- No turd files; use persistent undo instead
opt.backup = false
opt.swapfile = false
opt.undofile = true
vim.g.netrw_dirhistmax = 0

-- Searching
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"    -- live preview of :s substitutions

-- Ignores
opt.wildignore:append({
  "*.o", "*.out", "*.obj", ".git", "*.rbc", "*.rbo", "*.class", ".svn", "*.gem",
  "*.zip", "*.tar.gz", "*.tar.bz2", "*.rar", "*.tar.xz",
  "*/vendor/gems/*", "*/vendor/cache/*", "*/.bundle/*", "*/.sass-cache/*",
  "*/.vagrant/*", "*/.kitchen/*", "*/vendor/cookbooks/*",
  "*/tmp/*", "*.swp", "*~", "._*",
})

-- Diffing
opt.diffopt:append({ "vertical", "algorithm:histogram", "indent-heuristic" })

-- Misc
opt.updatetime = 250
opt.mouse = "a"
-- opt.clipboard = "unnamedplus"  -- alias unnamed register to system clipboard

-- Remote-plugin providers: none of the plugins here need them
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

-- vim-ruby (ships with Neovim)
vim.g.ruby_indent_assignment_style = "variable"
vim.g.ruby_indent_block_style = "do"
