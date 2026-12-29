-- Plain vim options only (no keymaps here).
local o = vim.opt

o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.cursorline = true
o.wrap = false
o.scrolloff = 8
o.termguicolors = true

o.ignorecase = true
o.smartcase = true

o.splitbelow = true
o.splitright = true

o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.smartindent = true

o.undofile = true
o.swapfile = false
o.clipboard = "unnamedplus"
o.mouse = "a"

o.updatetime = 300
o.timeoutlen = 500
o.virtualedit = "block"
o.completeopt = "menu,menuone,noselect"
o.showmode = false -- the statusline shows the mode

-- Folds come from treesitter, so every function, block and table that the
-- parser knows folds. Files open fully unfolded; za toggles, zM/zR close/open all.
o.foldmethod = "expr"
o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
o.foldlevel = 99
o.foldlevelstart = 99
