return {
  -- Colorscheme. No official Claude theme exists for Neovim, so "claude" is
  -- astrodark recoloured with Claude's dark-mode UI palette: warm charcoal
  -- background #262624, cream text #C2C0B6, terracotta accent #D97757.
  -- Set `theme = "astrodark"` to go back to stock AstroNvim.
  {
    "AstroNvim/astrotheme",
    lazy = false,
    priority = 900,
    config = function()
      local theme = "claude" -- "claude" | "astrodark"

      local palettes = {}
      if theme == "claude" then
        local accent, selection = "#D97757", "#3A2E27"
        palettes.astrodark = {
          ui = {
            accent = accent, title = accent, scrollbar = accent, orange = "#E08A5E",
            -- darker backgrounds: editor, then explorer/floats darker still
            base = "#1B1A19", inactive_base = "#161514", tool = "#141413",
            tabline = "#101010", statusline = "#101010", split = "#101010",
            -- none_text also colours NonText/LineNr: explorer hidden/untracked
            -- files, tree lines, line numbers. Keep it clearly readable.
            float = "#141413", prompt = "#1F1E1C", border = "#403D38", none_text = "#77736A",
            current_line = "#242321", highlight = "#242321",
            selection = selection, menu_selection = selection,
            -- brighter text for contrast
            winbar = "#9C988E", text = "#C9C6BB", text_active = "#F2F0E8",
            text_inactive = "#7F7B72", text_match = "#FFFFFF",
          },
          syntax = {
            text = "#DAD8CE", comment = "#8A857B", mute = "#7F7B72",
            orange = "#D97757", yellow = "#E3B65C", red = "#E8807A", green = "#9DBF6E",
            cyan = "#6FBFB0", blue = "#7AAFD8", purple = "#C79BDB",
          },
        }
      end

      require("astrotheme").setup { palettes = palettes }
      vim.cmd.colorscheme "astrodark"
    end,
  },

  -- Tab bar: open buffers as tabs along the top. Switch with <M-n>/<M-p>
  -- (keymaps.lua); no keys are bound here.
  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { "nvim-mini/mini.icons" },
    opts = {
      options = {
        mode = "buffers",
        always_show_bufferline = true,
        -- Don't list empty unnamed ([No Name]) buffers or directory buffers
        -- (from `nvim .`) as tabs. An unnamed buffer with edits still shows.
        custom_filter = function(bufnr)
          local name = vim.api.nvim_buf_get_name(bufnr)
          if name == "" then return vim.bo[bufnr].modified end
          return vim.fn.isdirectory(name) == 0
        end,
        close_command = function(n) Snacks.bufdelete(n) end,
        right_mouse_command = function(n) Snacks.bufdelete(n) end,
        offsets = {
          { filetype = "snacks_layout_box", text = "Explorer", highlight = "Directory", separator = true },
          { filetype = "snacks_picker_list", text = "Explorer", highlight = "Directory", separator = true },
        },
      },
    },
  },

  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-mini/mini.icons" },
    opts = { options = { globalstatus = true } },
  },

  -- Icons (shared by lualine, snacks, which-key)
  {
    "nvim-mini/mini.icons",
    lazy = true,
    opts = {},
    init = function()
      package.preload["nvim-web-devicons"] = function()
        require("mini.icons").mock_nvim_web_devicons()
        return package.loaded["nvim-web-devicons"]
      end
    end,
  },

  -- Popup showing available keys after a prefix (e.g. <Leader>). It shows keys
  -- only; it binds none of its own except its help popups.
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      delay = 300,
      spec = {
        { "<leader>b", group = "Buffers" },
        { "<leader>f", group = "Find" },
      },
    },
  },
}
