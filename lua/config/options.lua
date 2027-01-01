local o, g, env, fn, lsp, diagnostic = vim.o, vim.g, vim.env, vim.fn, vim.lsp, vim.diagnostic

g.mapleader = " "
g.maplocalleader = "\\"
g.autoformat = true

-- tab -> spaces
-- :retab!
o.listchars = { tab = "▸~", trail = "▫" }
o.fillchars = "diff: "
o.shiftwidth = 2
o.tabstop = 2
o.formatexpr = "v:lua.require'conform'.formatexpr()"
o.formatoptions = "jcroqlnt"
o.completeopt = "menu,menuone,noselect"
-- opt.fileencodings = { "utf-8", "gbk", "ucs-bom", "cp936" }
o.expandtab = true
o.number = true
o.clipboard = env.SSH_TTY and "" or "unnamedplus"
o.wrap = true
o.linebreak = false
o.spell = false
o.termguicolors = true
o.conceallevel = 2
o.undofile = true
o.undolevels = 10000
o.smartindent = true
o.laststatus = 3
o.timeoutlen = 1000

local function setup_lsp()
  local config_files = fn.glob(fn.stdpath("config") .. "/lsp/*.lua", false, true)
  local servers = {}

  for _, file in ipairs(config_files) do
    local server_name = fn.fnamemodify(file, ":t:r")
    table.insert(servers, server_name)
  end

  lsp.enable(servers)
end

setup_lsp()
diagnostic.config({ signs = { text = { "", "", "", "" } }, float = { header = "" } })
