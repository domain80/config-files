-- snacks.nvim: picker (files/grep/buffers), explorer (sidebar tree),
-- notifications and input popups. No keys are bound here: use :Files, :Grep,
-- :Buffers, :Recent, :Explorer (lua/config/commands.lua) until you pick keys.
return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    picker = {
      enabled = true,
      sources = {
        explorer = {
          -- default sidebar width is 40; slightly narrower
          layout = { preset = "sidebar", preview = false, layout = { width = 34, min_width = 34 } },
          win = {
            list = {
              keys = {
                -- Direction keys, in addition to the built-in l / h:
                ["<Right>"] = "confirm", -- open file / expand directory
                ["<Left>"] = "explorer_close", -- collapse directory
              },
            },
          },
        },
      },
    },
    explorer = { enabled = true, replace_netrw = true },
    notifier = { enabled = true },
    input = { enabled = true },
    bigfile = { enabled = true },
    quickfile = { enabled = true },
  },
}
