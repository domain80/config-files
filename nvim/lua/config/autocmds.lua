-- Flash the text you just yanked/copied
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("user_yank_highlight", { clear = true }),
  callback = function() vim.hl.on_yank { timeout = 200 } end,
})

-- Hot reload: saving a file in this config applies it to the running editor.
--   lua/config/{options,keymaps,commands,autocmds}.lua -> re-run right here.
--   lua/plugins/*.lua                                  -> lazy.nvim re-applies
--                                                         changed plugin specs
--                                                         (change_detection in
--                                                         config/lazy.lua).
-- Not hot-reloadable (needs a restart): init.lua, config/lazy.lua. Also,
-- removing a keymap/command from a file only takes effect after a restart;
-- adding or changing one is applied immediately.
local config_dir = vim.uv.fs_realpath(vim.fn.stdpath "config")

vim.api.nvim_create_autocmd("BufWritePost", {
  group = vim.api.nvim_create_augroup("user_config_reload", { clear = true }),
  pattern = "*.lua",
  callback = function(args)
    local file = vim.uv.fs_realpath(args.file)
    if not file or file:sub(1, #config_dir + 1) ~= config_dir .. "/" then return end
    local rel = file:sub(#config_dir + 2)

    if rel == "init.lua" or rel == "lua/config/lazy.lua" then
      vim.notify(rel .. " changed: restart Neovim to apply it.", vim.log.levels.WARN)
      return
    end

    -- Plugin spec files: re-parse the specs, then re-run each plugin defined
    -- in this file (its opts/config), e.g. the theme palette or tab bar.
    if rel:match "^lua/plugins/.+%.lua$" then
      vim.schedule(function()
        local chunk, cerr = loadfile(file)
        local ok, specs = false, nil
        if chunk then ok, specs = pcall(chunk) end
        if not ok or type(specs) ~= "table" then
          vim.notify("Cannot reload " .. rel .. ":\n" .. tostring(cerr or specs), vim.log.levels.ERROR)
          return
        end
        if type(specs[1]) == "string" then specs = { specs } end -- single spec

        require("lazy.core.plugin").load()
        local plugins = require("lazy.core.config").plugins
        local names = {}
        for _, spec in ipairs(specs) do
          local src = type(spec) == "table" and (spec.name or spec[1]) or spec
          local name = type(src) == "string" and src:gsub("%.git$", ""):match "[^/]+$"
          local plugin = name and plugins[name]
          if plugin then
            local rok, rerr = pcall(require("lazy.core.loader").reload, plugin)
            if rok then
              names[#names + 1] = name
            else
              vim.notify("Error reloading " .. name .. ":\n" .. tostring(rerr), vim.log.levels.ERROR)
            end
          end
        end
        if #names > 0 then vim.notify("Reloaded plugins: " .. table.concat(names, ", "), vim.log.levels.INFO) end
      end)
      return
    end

    local mod = rel:match "^lua/(config/.+)%.lua$"
    if not mod then return end
    mod = mod:gsub("/", ".")

    package.loaded[mod] = nil
    local ok, err = pcall(require, mod)
    if ok then
      vim.notify("Reloaded " .. mod, vim.log.levels.INFO)
    else
      vim.notify("Error reloading " .. mod .. ":\n" .. tostring(err), vim.log.levels.ERROR)
    end
  end,
})
