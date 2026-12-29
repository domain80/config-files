-- Leaders (carried over from your AstroNvim config). Must be set before lazy.
vim.g.mapleader = " "
vim.g.maplocalleader = ","

require "config.options"
require "config.lazy"
require "config.keymaps"
require "config.commands"
require "config.autocmds"
require "config.autoinstall"
