# nvim-config

My Neovim config: lazy.nvim, snacks.nvim (picker and explorer), AstroNvim-style keys, and language servers and syntax parsers installed automatically the first time you open a file type.

Every key is in [KEYMAPS.md](KEYMAPS.md), and `lua/config/keymaps.lua` is the only file that binds keys.

## Install

Needs Neovim 0.12 or later, git, a C compiler and ripgrep.

With [nvim-to](https://github.com/domain80/nvim-to) (it keeps your current config):

```sh
nvim-to pull domain80/nvim-config
NVIM_APPNAME=nvim-from-nvim-config nvim
```

Or by hand, into a separate folder:

```sh
git clone https://github.com/domain80/nvim-config ~/.config/nvim-config
NVIM_APPNAME=nvim-config nvim
```

To make it your main config, move your current `~/.config/nvim` aside and clone into `~/.config/nvim` instead.
