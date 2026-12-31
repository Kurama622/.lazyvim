-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local set = vim.keymap.set

local all_maps = {
  -- Normal mode mappings
  {
    mode = "n",
    lhs = "S",
    rhs = function()
      if vim.fn.expand("%") ~= "" then
        vim.cmd("silent write")
      else
        vim.ui.input({ prompt = "Save As: " }, function(name)
          if name then
            vim.cmd("silent saveas " .. name)
          end
        end)
      end
    end,
    opts = {
      noremap = true,
      silent = true,
    },
  },
  { mode = "n", lhs = "Q", rhs = "<cmd>quit<cr>" },
  { mode = "n", lhs = "<up>", rhs = ":res +5<cr>", opts = { noremap = true, silent = true } },
  { mode = "n", lhs = "<down>", rhs = ":res -5<cr>", opts = { noremap = true, silent = true } },
  { mode = "n", lhs = "<left>", rhs = ":vertical resize -5<cr>", opts = { noremap = true, silent = true } },
  { mode = "n", lhs = "<right>", rhs = ":vertical resize +5<cr>", opts = { noremap = true, silent = true } },
  -- {
  --   mode = "n",
  --   lhs = "<leader>am",
  --   rhs = function()
  --     require("llm.common.api").ModelsPreview()
  --   end,
  --   opts = { noremap = true, silent = true, desc = " AI Models List" },
  -- },
  { mode = "n", lhs = "<leader><tab><tab>", rhs = "<cmd>tabnew<cr>", opts = { desc = "New Tab" } },
  { mode = "n", lhs = "<leader>-", rhs = "<C-W>s", opts = { desc = "Split Window Below", remap = true } },
  { mode = "n", lhs = "<leader>|", rhs = "<C-W>v", opts = { desc = "Split Window Right", remap = true } },
  {
    mode = { "n", "s" },
    lhs = "<esc>",
    rhs = function()
      vim.cmd("noh")
      return "<esc>"
    end,
    opts = { expr = true, desc = "Escape and Clear hlsearch" },
  },
  {
    mode = { "t" },
    lhs = "<C-Space>",
    rhs = function()
      return "<C-\\><C-n>"
    end,
    opts = { expr = true, desc = "terminal mode -> normal mode" },
  },
}

for _, mapping in ipairs(all_maps) do
  set(mapping.mode, mapping.lhs, mapping.rhs, mapping.opts or {})
end

-- require("lazy.view.config").keys.close = "<Esc>"

-- <leader>fc open nvim config
