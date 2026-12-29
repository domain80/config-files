-- Completion popup. blink.cmp has no neutral "no keys" mode, so the keymap
-- below is its stock "default" preset, listed in KEYMAPS.md. Change it when
-- you decide how you want to accept/navigate completions.
return {
  "saghen/blink.cmp",
  version = "1.*",
  event = "InsertEnter",
  opts = {
    keymap = { preset = "default" },
    sources = { default = { "lsp", "path", "snippets", "buffer" } },
    completion = { documentation = { auto_show = true } },
  },
}
