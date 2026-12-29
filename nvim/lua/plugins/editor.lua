return {
  -- Syntax highlighting / parsers (main branch; needs the tree-sitter CLI,
  -- installed through Mason in lsp.lua)
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require "nvim-treesitter"
      ts.setup {}
      if vim.fn.executable "tree-sitter" == 1 then
        ts.install { "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "bash", "json", "yaml", "javascript", "typescript", "python" }
      end
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args) pcall(vim.treesitter.start, args.buf) end,
      })
    end,
  },

  -- Git signs in the gutter (no keymaps bound)
  { "lewis6991/gitsigns.nvim", event = { "BufReadPost", "BufNewFile" }, opts = {} },

  -- Auto-close brackets/quotes
  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },

  -- jk / jj in rapid succession = <Esc> in insert mode (same as AstroNvim)
  {
    "max397574/better-escape.nvim",
    event = "VeryLazy",
    opts = {
      timeout = 300,
      default_mappings = false,
      mappings = {
        i = { j = { k = "<Esc>", j = "<Esc>" } },
      },
    },
  },

  -- Highlights the bracket pair around the cursor (and the match when the
  -- cursor is on one). All of matchup's own keys/text objects are disabled.
  {
    "andymass/vim-matchup",
    event = { "BufReadPost", "BufNewFile" },
    init = function()
      vim.g.matchup_mappings_enabled = 0
      vim.g.matchup_text_obj_enabled = 0
      vim.g.matchup_matchparen_deferred = 1
      vim.g.matchup_matchparen_hi_surround_always = 1
    end,
  },
}
