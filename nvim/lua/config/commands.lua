-- Commands (not shortcuts) so everything is reachable before you pick keys.
-- Type e.g. `:Files` or `:Explorer`.
local cmd = vim.api.nvim_create_user_command

cmd("Explorer", function() Snacks.explorer() end, { desc = "Toggle file explorer" })
cmd("Files", function() Snacks.picker.files() end, { desc = "Find files" })
cmd("Grep", function() Snacks.picker.grep() end, { desc = "Live grep" })
cmd("Buffers", function() Snacks.picker.buffers() end, { desc = "Open buffers" })
cmd("Recent", function() Snacks.picker.recent() end, { desc = "Recent files" })
cmd("Pickers", function() Snacks.picker() end, { desc = "List all pickers" })
cmd("Format", function() vim.lsp.buf.format { async = true } end, { desc = "Format buffer via LSP" })
