-- ═══════════════════════════════════════════════════════════════════════════
-- YOUR keymaps. This is the ONLY place this config binds keys itself.
-- Nothing else is bound unless you ask for it (see KEYMAPS.md for the keys
-- that plugins/Neovim provide on their own).
-- ═══════════════════════════════════════════════════════════════════════════

local map = vim.keymap.set
local opts = function(desc) return { noremap = true, silent = true, desc = desc } end

-- Ported from your AstroNvim config (shared/editing.lua)
map({ "n", "v", "o" }, "H", "^", opts "Go to first non-blank character")
map({ "n", "v", "o" }, "^", "H", opts "Go to top of screen")
map({ "n", "v", "o" }, "L", "$", opts "Go to end of line")
map({ "n", "v", "o" }, "$", "L", opts "Go to bottom of screen")
map({ "n", "v", "o" }, "U", "<C-r>", opts "Redo")

-- Explorer / pickers (AstroNvim-style leader keys)
map("n", "<Leader>e", function() Snacks.explorer() end, opts "Toggle file explorer")
map("n", "<Leader>ff", function() Snacks.picker.files() end, opts "Find files")
map("n", "<Leader>fw", function() Snacks.picker.grep() end, opts "Live grep (find words)")

-- Buffers: Option+N next, Option+P previous. <M-> = Option; the terminal must
-- send Option as Meta/Esc+ (iTerm2: Profiles > Keys > Left Option key = Esc+).
map("n", "<M-n>", "<Cmd>bnext<CR>", opts "Next buffer")
map("n", "<M-p>", "<Cmd>bprevious<CR>", opts "Previous buffer")

-- <Leader>b buffer menu (mnemonic letters) + <Leader>q close
local function close_side(side)
  local cur = vim.api.nvim_get_current_buf()
  local list = vim.tbl_map(function(b) return b.bufnr end, vim.fn.getbufinfo { buflisted = 1 })
  local idx = vim.fn.index(list, cur)
  for i, buf in ipairs(list) do
    if (side == "left" and i - 1 < idx) or (side == "right" and i - 1 > idx) then
      Snacks.bufdelete(buf)
    end
  end
end

map("n", "<Leader>bb", function() Snacks.picker.buffers() end, opts "Pick buffer")
map("n", "<Leader>bx", function() Snacks.bufdelete() end, opts "Close buffer")
map("n", "<Leader>bo", function() Snacks.bufdelete.other() end, opts "Close all other buffers")
map("n", "<Leader>bh", function() close_side "left" end, opts "Close buffers to the left")
map("n", "<Leader>bl", function() close_side "right" end, opts "Close buffers to the right")
-- <Leader>q: close the buffer; when no real file buffer is open (only the
-- explorer, an empty [No Name] buffer or a directory buffer from `nvim .`),
-- quit ALL of Neovim in one press. Prompts if something is unsaved.
local function close_or_quit()
  local real = vim.tbl_filter(function(b)
    if b.changed == 1 then return true end
    return b.name ~= "" and vim.bo[b.bufnr].buftype == "" and vim.fn.isdirectory(b.name) == 0
  end, vim.fn.getbufinfo { buflisted = 1 })

  if #real == 0 then
    vim.cmd "confirm qall"
  elseif vim.bo.buflisted then
    Snacks.bufdelete()
  else
    vim.cmd "close" -- explorer, help, etc.: just close that window
  end
end
map("n", "<Leader>q", close_or_quit, opts "Close buffer / quit when none left")

-- <Leader>w: save the current buffer
map("n", "<Leader>w", "<Cmd>write<CR>", opts "Save buffer")

-- <Leader>/: toggle comment on the current line or the selected lines, using
-- Neovim's built-in gcc / gc (hence remap). A count works: 3<Leader>/
map("n", "<Leader>/", "gcc", { remap = true, silent = true, desc = "Toggle comment line" })
map("x", "<Leader>/", "gc", { remap = true, silent = true, desc = "Toggle comment selection" })

-- <Leader>Q: quit Neovim outright (AstroNvim's "Exit"); asks before discarding
-- unsaved changes.
map("n", "<Leader>Q", "<Cmd>confirm qall<CR>", opts "Quit Neovim")

-- gd: go to definition. Only in buffers with an LSP attached, so plain buffers
-- keep Neovim's built-in gd (local declaration search). Several definitions
-- open a picker; one jumps straight there.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp_keys", { clear = true }),
  callback = function(args)
    map("n", "gd", function() Snacks.picker.lsp_definitions() end, {
      buffer = args.buf, noremap = true, silent = true, desc = "Go to definition",
    })
  end,
})

-- Window navigation, as in AstroNvim: <C-h/j/k/l> = move to left/below/above/
-- right window. <C-l> from the explorer goes back to the buffer.
map("n", "<C-j>", "<C-w>j", opts "Move to below split")
map("n", "<C-k>", "<C-w>k", opts "Move to above split")
map("n", "<C-l>", "<C-w>l", opts "Move to right split")

-- <C-h>: jump to the explorer when it's open, else the window to the left
map("n", "<C-h>", function()
  local explorer = Snacks.picker.get({ source = "explorer" })[1]
  if explorer then
    explorer:focus "list"
  else
    vim.cmd "wincmd h"
  end
end, opts "Focus explorer (or window to the left)")
