# Keymaps

Only `lua/config/keymaps.lua` binds keys in this config. Everything below is
**provided by Neovim or a plugin**, not chosen by us. Tell me which to keep,
change or disable.

## Yours (lua/config/keymaps.lua)
| Keys | Action |
|---|---|
| `H` / `L` | line start (first non-blank) / line end |
| `^` / `$` | top / bottom of screen (swapped) |
| `U` | redo |

| `jk` / `jj` (insert, typed quickly) | back to normal mode (better-escape.nvim, 300 ms, as in AstroNvim) |
| `gd` | go to definition (in buffers with a language server attached; one hit jumps, several open a picker) |
| `<Leader>e` | toggle file explorer |
| `<Leader>ff` | find files |
| `<Leader>fw` | live grep (find words) |
| `<M-n>` / `<M-p>` (Option+N / Option+P) | next / previous buffer; needs the terminal to send Option as Esc+/Meta |
| `<Leader>bb` | pick buffer (picker) |
| `<Leader>bx` | close buffer |
| `<Leader>bo` | close all other buffers |
| `<Leader>bh` / `<Leader>bl` | close buffers to the left / right |
| `<Leader>q` | close buffer; with no real file buffer open (only the explorer, an empty buffer or a directory from `nvim .`) it quits ALL of Neovim in one press, prompting if something is unsaved |
| `<Leader>w` | save the current buffer |
| `<Leader>/` | toggle comment on the current line, or on the selected lines (visual mode) |
| `<Leader>Q` | quit Neovim outright (AstroNvim's key); asks first if anything is unsaved |
| `<C-h>` | focus the explorer when open, otherwise move to the window on the left |
| `<C-j>` / `<C-k>` / `<C-l>` | move to the window below / above / right (`<C-l>` from the explorer returns to the buffer); AstroNvim's set |

Leader `<Space>`, local leader `,`.

## Commands instead of shortcuts (lua/config/commands.lua)
`:Explorer` `:Files` `:Grep` `:Buffers` `:Recent` `:Pickers` `:Format`

## Plugin-provided keys, active only in that plugin's window
**snacks explorer** (sidebar): `l` or `→` open/expand, `h` or `←` collapse
(arrow keys added by us in lua/plugins/snacks.lua), `<BS>` up a dir,
`a` add, `d` delete, `r` rename, `c` copy, `m` move, `y` yank, `p` paste,
`o` system open, `P` preview, `H` toggle hidden files, `I` toggle ignored,
`Z` collapse all, `u` refresh, `.` focus dir, `]g`/`[g` git hunks,
`]d`/`[d` diagnostics, `<c-t>` terminal.

**blink.cmp** (completion popup, `preset = "default"`): `<C-space>` open menu,
`<C-y>` accept, `<C-e>` hide, `<C-n>`/`<C-p>` or arrows select,
`<C-b>`/`<C-f>` scroll docs, `<Tab>`/`<S-Tab>` snippet jump.

**snacks picker** (`:Files` etc.): insert-mode `<C-n>`/`<C-p>` or arrows move,
`<CR>` open, `<C-s>` split, `<C-v>` vsplit, `<Esc>` close.

## Neovim built-ins worth knowing (0.11+)
LSP: `grn` rename, `gra` code action, `grr` references, `gri` implementation,
`grt` type definition, `gO` document symbols, `K` hover, `<C-s>` (insert)
signature help. `gc`/`gcc` comment toggle. `]d`/`[d` diagnostics.
`<C-w>h/j/k/l` window moves.
Folds (treesitter, files open unfolded): `za` toggle, `zc` close, `zo` open,
`zM` close all, `zR` open all, `zj`/`zk` next/previous fold.
