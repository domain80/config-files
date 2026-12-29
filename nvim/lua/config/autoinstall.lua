-- Auto-install, on first open of a file type:
--   1. the treesitter parser (syntax highlighting)
--   2. the language server (via Mason), then enable it for the open buffer
-- Needs network on first use of each language; afterwards it's all local.
-- Pick a different server for a language by editing `preferred` below.

local function notify(msg, level)
  vim.notify(msg, level or vim.log.levels.INFO, { title = "auto-install" })
end

-- ── Treesitter ──────────────────────────────────────────────────────────────
local ts_tried = {}

local function ensure_parser(buf, ft)
  local ok, ts = pcall(require, "nvim-treesitter")
  if not ok then return end
  local lang = vim.treesitter.language.get_lang(ft)
  if not lang or ts_tried[lang] then return end
  if vim.tbl_contains(ts.get_installed(), lang) then return end
  if not vim.tbl_contains(ts.get_available(), lang) then return end
  if vim.fn.executable "tree-sitter" == 0 then return end -- Mason installs it at startup

  ts_tried[lang] = true
  notify("Installing syntax parser: " .. lang)
  ts.install({ lang }):await(function()
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].filetype == ft then
        pcall(vim.treesitter.start, buf)
      end
    end)
  end)
end

-- ── LSP ─────────────────────────────────────────────────────────────────────
-- filetype -> lspconfig server name. Anything not listed falls back to the
-- first Mason-available server that handles the filetype.
local preferred = {
  lua = "lua_ls",
  python = "pyright",
  javascript = "ts_ls",
  javascriptreact = "ts_ls",
  typescript = "ts_ls",
  typescriptreact = "ts_ls",
  json = "jsonls",
  jsonc = "jsonls",
  yaml = "yamlls",
  html = "html",
  css = "cssls",
  scss = "cssls",
  less = "cssls",
  sh = "bashls",
  bash = "bashls",
  zsh = "bashls",
  markdown = "marksman",
  go = "gopls",
  gomod = "gopls",
  rust = "rust_analyzer",
  c = "clangd",
  cpp = "clangd",
  toml = "taplo",
  dockerfile = "dockerls",
  vim = "vimls",
  sql = "sqls",
  php = "intelephense",
  ruby = "ruby_lsp",
  java = "jdtls",
  kotlin = "kotlin_language_server",
  swift = "sourcekit", -- ships with Xcode, not Mason: skipped if not in Mason
  astro = "astro",
  svelte = "svelte",
  vue = "vue_ls",
  tex = "texlab",
  terraform = "terraformls",
}

local lsp_tried = {}

local function fallback_server(ft, map)
  local found = {}
  for server in pairs(map) do
    local ok, cfg = pcall(function() return vim.lsp.config[server] end)
    if ok and cfg and cfg.filetypes and vim.tbl_contains(cfg.filetypes, ft) then
      found[#found + 1] = server
    end
  end
  table.sort(found)
  return found[1]
end

local function ensure_lsp(ft)
  if ft == "" or vim.bo.buftype ~= "" then return end
  local ok_ml, ml = pcall(require, "mason-lspconfig")
  local ok_reg, registry = pcall(require, "mason-registry")
  if not (ok_ml and ok_reg) then return end

  local map = ml.get_mappings().lspconfig_to_package
  local server = preferred[ft] or fallback_server(ft, map)
  local pkg_name = server and map[server]
  if not pkg_name or lsp_tried[server] then return end
  lsp_tried[server] = true

  local function run()
    local ok, pkg = pcall(registry.get_package, pkg_name)
    if not ok then return notify("No Mason package for " .. server, vim.log.levels.WARN) end

    if pkg:is_installed() then
      vim.lsp.enable(server)
      return
    end

    notify(("Installing language server: %s (%s)"):format(server, pkg_name))
    local handle = pkg:install()
    handle:once("closed", function()
      vim.schedule(function()
        if pkg:is_installed() then
          vim.lsp.enable(server) -- also attaches to buffers that are already open
          notify("Installed " .. server)
        else
          notify("Failed to install " .. server .. " (see :Mason)", vim.log.levels.ERROR)
        end
      end)
    end)
  end

  if pcall(registry.get_package, pkg_name) then
    run()
  else
    registry.refresh(function() vim.schedule(run) end) -- registry not loaded yet
  end
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_auto_install", { clear = true }),
  callback = function(args)
    local buf, ft = args.buf, args.match
    -- Let the buffer finish opening before any (possibly slow) work.
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(buf) then return end
      ensure_parser(buf, ft)
      ensure_lsp(ft)
    end)
  end,
})
