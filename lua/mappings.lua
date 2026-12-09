require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Gitsigns
map("n", "<leader>gs", function() require("gitsigns").stage_hunk() end, {desc = "git: Stage a hunk"})
map("n", "<leader>gr", function() require("gitsigns").reset_hunk() end, {desc = "git: Reset a hunk"})
map("n", "<leader>gp", function() require("gitsigns").preview_hunk() end, {desc = "git: Preview a hunk"})

-- Default move
map("n", "j", "gj")
map("n", "k", "gk")

-- Diagnostic
map("n", "K", function()
  -- Check if any floating window is already open in the current tabpage
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if vim.api.nvim_win_get_config(win).relative ~= "" then
      vim.lsp.buf.hover()
      return
    end
  end

  -- Otherwise, try opening diagnostics; if none exist, fall back to hover
  local _, win = vim.diagnostic.open_float()
  if not win then
    vim.lsp.buf.hover()
  end
end, { desc = "Open diagnostic or LSP hover" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- LSP
local builtin = require("telescope.builtin")
map("n", "gW", function() builtin.lsp_dynamic_workspace_symbols() end , {desc = "LSP Workspace Symbols"})

-- Dbee
map("n", "<leader>dt", function() require("dbee").toggle() end, {desc = "Dbee: Toggle"})

map("i", "<S-BS>", "<ESC>vBgUEa")
map("n", "<S-BS>", "vBgUE")

