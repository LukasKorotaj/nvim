require("nvchad.configs.lspconfig").defaults()

vim.diagnostic.config({
  virtual_lines = false,
  virtual_text = false
})

-- sqls connections are defined in ~/.config/sqls/config.yml
local servers = { "html", "cssls", "pyright", "gopls", "golangci_lint_ls", "sqls" }
vim.lsp.config("pyright", {
  settings = {
    pyright = {
      venvPath = "./venv"
    }
  }
})
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
